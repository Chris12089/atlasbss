-- Decompiled with Potassium's decompiler.

local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
local Menus = require(game.ReplicatedStorage.Menus);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local HoneycombFileTools = require(game.ReplicatedStorage.HoneycombFileTools);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local Value = script:WaitForChild("Color").Value;
local u1 = Value:lerp(Color3.fromRGB(255, 255, 255), 0.25);
local MenuTitle = require(game.ReplicatedStorage.Gui.MenuTitle);
local BeeTypeInfoBox = require(game.ReplicatedStorage.Gui.BeeTypeInfoBox);
local Color3_fromRGB_ret = Color3.fromRGB(27, 42, 53);
local u2 = {};
local u3 = {};
local v4 = {};

for _, v in ipairs(BeeTypes.GetColorNames()) do
    u2[v] = BeeTypes.ColorNameToColor3(v):lerp(Color3.new(0, 0, 0), 0.15);
    u3[v] = u2[v];
end;

local function makeProtoBeeTypeRow() -- Line: 46
    -- upvalues: BeeTypes (copy), u1 (copy), Color3_fromRGB_ret (copy)
    local Type = BeeTypes:GetType("Basic");
    local ImageButton = Instance.new("ImageButton");
    ImageButton.BackgroundColor3 = u1;
    ImageButton.BorderSizePixel = 0;
    ImageButton.ImageTransparency = 1;
    ImageButton.AutoButtonColor = true;
    local Frame = Instance.new("Frame");
    Frame.Name = "TextBackground";
    Frame.BorderSizePixel = 0;
    Frame.BackgroundTransparency = 0.3;
    Frame.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame.Parent = ImageButton;
    Frame.Size = UDim2.new(0.675, 0, 1, 0);
    Frame.Position = UDim2.new(0.32499999999999996, 0, 0, 0);
    Frame.Selectable = false;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ImageColor3 = Color3.fromRGB(27, 42, 53);
    ImageLabel.Image = script.StarIcon.Texture;
    ImageLabel.ImageTransparency = 0.5;
    ImageLabel.Name = "StarIcon";
    ImageLabel.Size = UDim2.new(0.1, 0, 0.25, 0);
    ImageLabel.Position = UDim2.new(0.875, 0, 0.05, 0);
    ImageLabel.Parent = ImageButton;
    ImageLabel.Selectable = false;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "TypeName";
    TextLabel.Font = "Highway";
    TextLabel.BorderSizePixel = 0;
    TextLabel.Parent = ImageButton;
    TextLabel.BackgroundColor3 = Color3.new(255, 255, 255);
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Text = "Basic Bee";
    TextLabel.TextWrapped = true;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Size = UDim2.new(0.625, 0, 0.33999999999999997, 0);
    TextLabel.Position = UDim2.new(0.35, 0, 0, 0);
    TextLabel.TextSize = 24;
    TextLabel.Selectable = false;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Description";
    TextLabel2.Font = "Highway";
    TextLabel2.BorderSizePixel = 0;
    TextLabel2.Parent = ImageButton;
    TextLabel2.BackgroundColor3 = Color3.new(255, 255, 255);
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.Text = Type.Description;
    TextLabel2.TextWrapped = true;
    TextLabel2.TextYAlignment = "Center";
    TextLabel2.Size = UDim2.new(0.625, 0, 0.6200000000000001, 0);
    TextLabel2.Position = UDim2.new(0.35, 0, 0.33999999999999997, 0);
    TextLabel2.TextSize = 17;
    TextLabel2.Selectable = false;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "Icon";
    ImageLabel2.Parent = ImageButton;
    ImageLabel2.BackgroundTransparency = 0;
    ImageLabel2.Position = UDim2.new(0.028124999999999997, 0, 0.125, 0);
    ImageLabel2.Size = UDim2.new(0, 80, 0, 80);
    ImageLabel2.ImageTransparency = 0;
    ImageLabel2.BorderSizePixel = 2;
    ImageLabel2.Selectable = false;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Count";
    TextLabel3.Font = "SourceSansBold";
    TextLabel3.BorderSizePixel = 0;
    TextLabel3.Parent = ImageLabel2;
    TextLabel3.BackgroundColor3 = Color3.new(255, 255, 255);
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.Text = "x5";
    TextLabel3.TextStrokeTransparency = 0;
    TextLabel3.TextColor3 = Color3.new(245, 245, 245);
    TextLabel3.TextStrokeColor3 = Color3_fromRGB_ret;
    TextLabel3.TextSize = 26;
    TextLabel3.Size = UDim2.new(0.7, 0, 0.55, 0);
    TextLabel3.Position = UDim2.new(0.55, 0, 0.875, 0);
    TextLabel3.Selectable = false;

    return ImageButton;
end;

local u5 = nil;

local function makeBeeTypeRow(u6, u7) -- Line: 173
    -- upvalues: u5 (ref), makeProtoBeeTypeRow (copy), ScreenInfo (copy), BeeTypes (copy), Color3_fromRGB_ret (copy), BeeTypeInfoBox (copy), ClientStatCache (copy), HoneycombFileTools (copy), u2 (copy), u3 (copy)
    if not u5 then
        u5 = makeProtoBeeTypeRow(u7);
        ScreenInfo.ResizeGui(u5);
    end;

    local Type = BeeTypes:GetType(u6);
    local v8 = u5:Clone();
    v8.Size = u7.VisibleRowSize();
    v8.TextBackground.BackgroundColor3 = Type.ColorType3:lerp(Color3.new(1, 1, 1), 0.25);
    v8.Icon.Image = Type.FaceOutline;
    v8.Icon.ImageColor3 = Type.FaceColor;
    v8.Icon.BackgroundColor3 = Type.BodyColor;
    local TypeName = v8:FindFirstChild("TypeName");
    TypeName.Text = u6 .. " Bee";
    local v9 = Color3_fromRGB_ret;

    if Type.Rarity ~= "Common" then
        v9 = Type.RarityColor3;
        TypeName.TextStrokeColor3 = Color3_fromRGB_ret;
    end;

    local u10 = false;

    local function buttonPress(p11) -- Line: 208
        -- upvalues: u10 (ref), BeeTypeInfoBox (ref), u6 (copy), u7 (copy)
        if u10 then
            return;
        end;

        u10 = true;
        BeeTypeInfoBox.Update(u6);
        local Child = u7.GetChild("BeeTypeInfo");

        if Child then
            Child.Toggle();
        end;

        task.wait(0.2);
        u10 = false;
    end;

    if game:GetService("UserInputService").TouchEnabled then
        v8.TouchTap:connect(buttonPress);
    else
        v8.MouseButton1Click:connect(buttonPress);
    end;

    local v12 = ClientStatCache:Get("Honeycomb");
    local v13 = HoneycombFileTools.CountType(v12, u6);
    local v14 = ClientStatCache:Get("DiscoveredBees");
    local v15 = false;

    for _, v in ipairs(v14) do
        if v == u6 then
            v15 = true;
            break;
        end;
    end;

    if require(game.ReplicatedStorage.HoneycombFileTools).HasGiftedType(v12, u6) then
        v8.StarIcon.ImageTransparency = 0;
    elseif require(game.ReplicatedStorage.StatTools).GetDiscoveredGiftedTypesMap(ClientStatCache:Get())[u6] then
        v8.StarIcon.ImageTransparency = 0.85;
    else
        v8.StarIcon.ImageTransparency = 1;
    end;

    local Description = v8:FindFirstChild("Description");

    if v15 then
        Description.Text = Type.Description;
        TypeName.TextColor3 = v9;
        v8.Icon.ImageTransparency = 0;
        v8.Icon.BackgroundTransparency = 0;
        v8.BackgroundColor3 = u2[Type.ColorType];

        if Type.Rarity ~= "Common" then
            TypeName.TextStrokeTransparency = 0;
        end;

        if v13 > 0 then
            v8.Icon.Count.Text = "x" .. v13;
        else
            v8.Icon.Count.Text = "";
        end;
    else
        Description.Text = "(Undiscovered)";
        Description.TextTransparency = 0.5;
        v8.Icon.Count.Text = "";
        v8.BackgroundColor3 = u3[Type.ColorType];
        TypeName.TextColor3 = v9:lerp(Color3.new(0.7, 0.7, 0.7), 0.5);

        if Type.Rarity ~= "Common" then
            TypeName.TextStrokeTransparency = 0.45;
        end;

        v8.Icon.ImageTransparency = 0.55;
        v8.Icon.BackgroundTransparency = 0.55;
    end;

    return v8;
end;

function v4.Create() -- Line: 334
    -- upvalues: Menus (copy), Value (copy), BeeTypeInfoBox (copy), MenuTitle (copy), u1 (copy), ScreenInfo (copy), ClientStatCache (copy), u2 (copy), BeeTypes (copy), Color3_fromRGB_ret (copy), makeBeeTypeRow (copy)
    local u16 = Menus.Make("Bees", Value);
    u16.SetRowHeightScale(1.5);
    u16.HasTab = true;
    u16.DisplayName = "Bee Menu";
    u16.Decal = script:WaitForChild("Icon").Texture;
    u16.BackgroundTransparency = 0.2;
    local v17 = BeeTypeInfoBox.Create();
    u16.AddChild(v17);
    MenuTitle.AddTo(u16, "Bee Menu", u1);
    local _, u18 = ScreenInfo.GetTileSize();
    u16.AddRow(function() -- Line: 358
        -- upvalues: ClientStatCache (ref), u16 (copy), u2 (ref), u18 (copy)
        local v19 = ClientStatCache:Get();
        local v20 = "You Have " .. require(game.ReplicatedStorage.HoneycombFileTools).Count(v19.Honeycomb) .. " Bees";
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "EmptyMessage";
        local RowSize = u16.RowSize;
        TextLabel.Size = UDim2.new(RowSize.X.Scale, RowSize.X.Offset, RowSize.Y.Scale, (math.floor(RowSize.Y.Offset * 0.25 + 0.5)));
        TextLabel.BackgroundColor3 = u2.None:lerp(Color3.new(1, 1, 1), 0.5);
        TextLabel.BackgroundTransparency = 0;
        TextLabel.BorderSizePixel = 0;
        TextLabel.TextSize = 18 * u18;
        TextLabel.Font = "Highway";
        TextLabel.TextTransparency = 0;
        TextLabel.Text = v20;

        return TextLabel;
    end);
    u16.AddRow(function() -- Line: 402
        -- upvalues: ClientStatCache (ref), u16 (copy), u2 (ref), u18 (copy)
        local v21 = ClientStatCache:Get();
        local v22 = "You\'ve Discovered " .. require(game.ReplicatedStorage.StatTools).DiscoveredBeeCount(v21) .. " Types of Bees";
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "EmptyMessage";
        local RowSize = u16.RowSize;
        TextLabel.Size = UDim2.new(RowSize.X.Scale, RowSize.X.Offset, RowSize.Y.Scale, (math.floor(RowSize.Y.Offset * 0.25 + 0.5)));
        TextLabel.BackgroundColor3 = u2.None:lerp(Color3.new(1, 1, 1), 0.5);
        TextLabel.BackgroundTransparency = 0;
        TextLabel.BorderSizePixel = 0;
        TextLabel.TextSize = 18 * u18;
        TextLabel.Font = "Highway";
        TextLabel.TextTransparency = 0;
        TextLabel.Text = v22;

        return TextLabel;
    end);
    local success, result = pcall(function() -- Line: 449
        -- upvalues: u16 (copy)
        require(game.ReplicatedStorage.Gui.HiveComboMenu).AddTo(u16);
    end);

    if not success then
        warn("BeeMenu: the Hive Combos button wasn\'t added: " .. tostring(result));
    end;

    local RarityNames = BeeTypes.GetRarityNames();
    local RarityColors = BeeTypes.GetRarityColors();

    for _, v in ipairs(RarityNames) do
        u16.AddRow(function() -- Line: 481
            -- upvalues: v (copy), u18 (copy), RarityColors (copy), Color3_fromRGB_ret (ref), u16 (copy)
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "TypeName";
            TextLabel.Font = "Highway";
            TextLabel.BorderSizePixel = 0;
            TextLabel.Text = v .. " Bees";
            TextLabel.TextTransparency = 0;
            TextLabel.TextSize = 30 * u18;
            TextLabel.BackgroundTransparency = 1;
            TextLabel.TextColor3 = RarityColors[v];
            TextLabel.TextStrokeColor3 = Color3_fromRGB_ret;
            TextLabel.TextStrokeTransparency = 0;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
            local RowSize = u16.RowSize;
            TextLabel.Size = UDim2.new(RowSize.X.Scale, RowSize.X.Offset, RowSize.Y.Scale, (math.floor(RowSize.Y.Offset * 0.35 + 0.5)));
            local v23 = TextLabel:Clone();
            v23.Size = UDim2.new(1, 0, 1, 0);
            v23.Position = UDim2.new(0, -2 * u18, 0, -2 * u18);
            v23.Parent = TextLabel;
            TextLabel.TextColor3 = Color3_fromRGB_ret;
            TextLabel.TextTransparency = 0.4;
            TextLabel.TextStrokeTransparency = 0.4;

            return TextLabel;
        end);
        local TypesOfRarity = BeeTypes:GetTypesOfRarity(v);

        for _, v2 in ipairs(TypesOfRarity) do
            if not BeeTypes:Get(v2).Hidden then
                u16.AddRow(function() -- Line: 533
                    -- upvalues: makeBeeTypeRow (ref), v2 (copy), u16 (copy)
                    return makeBeeTypeRow(v2, u16);
                end);
            end;
        end;
    end;

    ClientStatCache:OnRefresh(function() -- Line: 538
        -- upvalues: u16 (copy)
        if u16.IsOpen then
            u16.ConstructContent();
        end;
    end);

    return u16;
end;

return v4;