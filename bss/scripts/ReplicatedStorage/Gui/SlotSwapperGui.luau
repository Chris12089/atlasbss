-- Decompiled with Potassium's decompiler.

local u1 = {};
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TextService = game:GetService("TextService");
local UserInputService = game:GetService("UserInputService");
local Events = require(game.ReplicatedStorage.Events);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local Translate = require(game.ReplicatedStorage.Translate);
local SlotSwapper = require(game.ReplicatedStorage.SlotSwapper);
local Highway = Enum.Font.Highway;
local TileScale = ScreenInfo.GetTileScale();

local function px(p2) -- Line: 85
    -- upvalues: TileScale (copy)
    return math.floor(p2 * TileScale + 0.5);
end;

local function textPx(p3) -- Line: 89
    -- upvalues: TileScale (copy)
    local math_floor_ret = math.floor(p3 * TileScale + 0.5);

    return math.max(8, math_floor_ret);
end;

local math_floor_ret = math.floor(560 * TileScale + 0.5);
local math_floor_ret2 = math.floor(66 * TileScale + 0.5);
local Color3_fromRGB_ret = Color3.fromRGB(50, 131, 255);
local math_floor_ret3 = math.floor(12 * TileScale + 0.5);
local math_floor_ret4 = math.floor(8 * TileScale + 0.5);
local Color3_fromRGB_ret2 = Color3.fromRGB(34, 87, 168);
local math_floor_ret5 = math.floor(8 * TileScale + 0.5);
local Color3_fromRGB_ret3 = Color3.fromRGB(247, 255, 249);
local math_floor_ret6 = math.floor(38 * TileScale + 0.5);
local math_max_ret = math.max(8, math_floor_ret6);
local math_floor_ret7 = math.floor(18 * TileScale + 0.5);
local math_max_ret2 = math.max(8, math_floor_ret7);
local math_floor_ret8 = math.floor(10 * TileScale + 0.5);
local math_floor_ret9 = math.floor(130 * TileScale + 0.5);
local Color3_fromRGB_ret4 = Color3.fromRGB(201, 39, 28);
local math_floor_ret10 = math.floor(8 * TileScale + 0.5);
local math_floor_ret11 = math.floor(30 * TileScale + 0.5);
local math_max_ret3 = math.max(8, math_floor_ret11);
local math_floor_ret12 = math.floor(200 * TileScale + 0.5);
local Color = BrickColor.Green().Color;
local Color2 = BrickColor.White().Color;
local Color4 = BrickColor.Red().Color;
local u4 = Color:Lerp(Color3.new(1, 1, 1), 0.4);
local u5 = nil;
local u6 = nil;
local u7 = false;
local u8 = false;
local u9 = false;
local u10 = 0;
local u11 = nil;
local u12 = nil;
local u13 = nil;
local u14 = nil;
local u15 = nil;
local u16 = {};
local u17 = 0;

local function getStats() -- Line: 157
    return require(game.ReplicatedStorage.ClientStatCache):Get();
end;

local function itemDisplayName() -- Line: 162
    -- upvalues: SlotSwapper (copy)
    local v18 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);

    return v18 and v18.DisplayName or SlotSwapper.ItemName;
end;

local function alert(p19) -- Line: 168
    -- upvalues: SlotSwapper (copy)
    local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
    local string_format = string.format;
    local v20 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
    AlertBoxes:Push(string_format(p19, v20 and v20.DisplayName or SlotSwapper.ItemName), nil, "Red");
end;

local function addCorner(p21, p22) -- Line: 173
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p22);
    UICorner.Parent = p21;

    return UICorner;
end;

local function getHive() -- Line: 180
    return require(game.ReplicatedStorage.HoneycombTools).GetLocalPlayerHoneycomb();
end;

local function getCellModel(p23, p24) -- Line: 185
    local LocalPlayerHoneycomb = require(game.ReplicatedStorage.HoneycombTools).GetLocalPlayerHoneycomb();

    if LocalPlayerHoneycomb then
        return LocalPlayerHoneycomb.Cells:FindFirstChild("C" .. p23 .. "," .. p24);
    end;

    return nil;
end;

local function getTargetCellModel() -- Line: 191
    -- upvalues: Players (copy)
    local Mouse = Players.LocalPlayer:GetMouse();

    if not Mouse then
        return nil;
    end;

    Mouse.TargetFilter = game.Workspace:FindFirstChild("Bees");

    return require(game.ReplicatedStorage.HoneycombTools).PartToCellModel(Mouse.Target);
end;

local function canChoose(p25, p26) -- Line: 205
    -- upvalues: u11 (ref), u12 (ref), SlotSwapper (copy)
    local v27 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v27 then
        return false;
    end;

    if u11 then
        return p25 == u11 and p26 == u12 and true or SlotSwapper.Check(v27.Honeycomb, v27.UnlockedCells, u11, u12, p25, p26) == true;
    end;

    return SlotSwapper.CanChoose(v27.Honeycomb, v27.UnlockedCells, p25, p26);
end;

local function beeName(p28, p29) -- Line: 221
    -- upvalues: SlotSwapper (copy)
    local v30 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if v30 then
        v30 = SlotSwapper.GetBee(v30.Honeycomb, p28, p29);
    end;

    if v30 and type(v30.Type) == "string" then
        return string.format("%s Bee", v30.Type);
    end;

    return nil;
end;

local function confirmText(p31, p32, p33, p34) -- Line: 234
    -- upvalues: SlotSwapper (copy)
    local v35 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if v35 then
        v35 = SlotSwapper.GetBee(v35.Honeycomb, p31, p32);
    end;

    local v36;

    if v35 and type(v35.Type) == "string" then
        v36 = string.format("%s Bee", v35.Type);
    else
        v36 = nil;
    end;

    local v37 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if v37 then
        v37 = SlotSwapper.GetBee(v37.Honeycomb, p33, p34);
    end;

    local v38;

    if v37 and type(v37.Type) == "string" then
        v38 = string.format("%s Bee", v37.Type);
    else
        v38 = nil;
    end;

    if v36 and v38 then
        return string.format("Swap %s with %s?", v36, v38);
    end;

    return not (v36 or v38) and "Swap these two slots?" or string.format("Move %s to the empty slot?", v36 or v38);
end;

local function lightCell(p39, p40) -- Line: 256
    if not (p39 and p39.Parent) then
        return;
    end;

    local Backplate = p39:FindFirstChild("Backplate");

    if not Backplate then
        return;
    end;

    Backplate.Transparency = 0;
    Backplate.Material = "Neon";
    Backplate.Color = p40;
end;

local function unlightCell(p41) -- Line: 265
    if not (p41 and p41.Parent) then
        return;
    end;

    local Backplate = p41:FindFirstChild("Backplate");
    local CellType = p41:FindFirstChild("CellType");

    if not (Backplate and CellType) then
        return;
    end;

    local HCCellTypes = require(game.ReplicatedStorage.HCCellTypes);
    Backplate.Material = "Plastic";
    Backplate.Transparency = HCCellTypes:GetTransparency(CellType.Value);
    Backplate.Color = HCCellTypes:GetColor(CellType.Value);
end;

local function chosenColor() -- Line: 277
    -- upvalues: u17 (ref), Color (copy), u4 (copy)
    local v42 = (os.clock() - u17) / 0.8 * 2 * 3.141592653589793;

    return Color:Lerp(u4, (1 - math.cos(v42)) * 0.5);
end;

local function isChosenCell(p43) -- Line: 289
    -- upvalues: u11 (ref), u12 (ref), u13 (ref), u14 (ref)
    if not p43 then
        return false;
    end;

    local Value = p43.CellX.Value;
    local Value2 = p43.CellY.Value;
    local v44;

    if Value == u11 and Value2 == u12 then
        v44 = true;
    elseif Value == u13 then
        v44 = Value2 == u14;
    else
        v44 = false;
    end;

    return v44;
end;

local function updateLights() -- Line: 295
    -- upvalues: u8 (ref), Players (copy), u15 (ref), u11 (ref), u12 (ref), u13 (ref), u14 (ref), unlightCell (copy), canChoose (copy), Color2 (copy), Color4 (copy), u9 (ref), u17 (ref), Color (copy), u4 (copy)
    local v45;

    if u8 then
        v45 = nil;
    else
        local Mouse = Players.LocalPlayer:GetMouse();

        if Mouse then
            Mouse.TargetFilter = game.Workspace:FindFirstChild("Bees");
            v45 = require(game.ReplicatedStorage.HoneycombTools).PartToCellModel(Mouse.Target);
        else
            v45 = nil;
        end;
    end;

    if v45 ~= u15 then
        if u15 then
            local v46 = u15;
            local v47;

            if v46 then
                local Value = v46.CellX.Value;
                local Value2 = v46.CellY.Value;

                if Value == u11 and Value2 == u12 then
                    v47 = true;
                elseif Value == u13 then
                    v47 = Value2 == u14;
                else
                    v47 = false;
                end;
            else
                v47 = false;
            end;

            if not v47 then
                unlightCell(u15);
            end;
        end;

        u15 = v45;
    end;

    if u15 then
        local v48 = u15;
        local v49;

        if v48 then
            local Value = v48.CellX.Value;
            local Value2 = v48.CellY.Value;

            if Value == u11 and Value2 == u12 then
                v49 = true;
            elseif Value == u13 then
                v49 = Value2 == u14;
            else
                v49 = false;
            end;
        else
            v49 = false;
        end;

        if not v49 then
            local v50 = u15;
            local v51;

            if canChoose(u15.CellX.Value, u15.CellY.Value) then
                v51 = Color2;
            else
                v51 = Color4;
            end;

            local v52 = v50 and (v50.Parent and v50:FindFirstChild("Backplate"));

            if v52 then
                v52.Transparency = 0;
                v52.Material = "Neon";
                v52.Color = v51;
            end;
        end;
    end;

    if u9 then
        return;
    end;

    local v53 = (os.clock() - u17) / 0.8 * 2 * 3.141592653589793;
    local v54 = Color:Lerp(u4, (1 - math.cos(v53)) * 0.5);

    if u11 then
        local v55 = u11;
        local v56 = u12;
        local LocalPlayerHoneycomb = require(game.ReplicatedStorage.HoneycombTools).GetLocalPlayerHoneycomb();
        local v57;

        if LocalPlayerHoneycomb then
            v57 = LocalPlayerHoneycomb.Cells:FindFirstChild("C" .. v55 .. "," .. v56);
        else
            v57 = nil;
        end;

        local v58 = v57 and v57.Parent and v57:FindFirstChild("Backplate");

        if v58 then
            v58.Transparency = 0;
            v58.Material = "Neon";
            v58.Color = v54;
        end;
    end;

    if u13 then
        local v59 = u13;
        local v60 = u14;
        local LocalPlayerHoneycomb = require(game.ReplicatedStorage.HoneycombTools).GetLocalPlayerHoneycomb();
        local v61;

        if LocalPlayerHoneycomb then
            v61 = LocalPlayerHoneycomb.Cells:FindFirstChild("C" .. v59 .. "," .. v60);
        else
            v61 = nil;
        end;

        if v61 then
            if not v61.Parent then
                return;
            end;

            local Backplate = v61:FindFirstChild("Backplate");

            if not Backplate then
                return;
            end;

            Backplate.Transparency = 0;
            Backplate.Material = "Neon";
            Backplate.Color = v54;
        end;
    end;
end;

local function clearLights() -- Line: 331
    -- upvalues: u15 (ref), unlightCell (copy), u11 (ref), getCellModel (copy), u12 (ref), u13 (ref), u14 (ref)
    if u15 then
        unlightCell(u15);
        u15 = nil;
    end;

    if u11 then
        unlightCell(getCellModel(u11, u12));
    end;

    if u13 then
        unlightCell(getCellModel(u13, u14));
    end;
end;

local function shownPosition() -- Line: 350
    -- upvalues: math_floor_ret12 (copy)
    return UDim2.new(0.5, 0, 1, -math_floor_ret12);
end;

local function hiddenPosition() -- Line: 354
    -- upvalues: math_floor_ret2 (copy), TileScale (copy)
    return UDim2.new(0.5, 0, 1, math_floor_ret2 + math.floor(20 * TileScale + 0.5));
end;

local function setMessage(p62) -- Line: 359
    -- upvalues: u6 (ref), Translate (copy), math_floor_ret8 (copy), math_floor_ret (copy), math_floor_ret4 (copy), math_floor_ret9 (copy), math_max_ret (copy), math_max_ret2 (copy), TextService (copy), Highway (copy)
    if not u6 then
        return;
    end;

    local v63 = Translate(p62);
    local v64 = u6.AbsoluteSize.X - 2 * math_floor_ret8;

    if v64 <= 0 then
        v64 = math_floor_ret - 3 * math_floor_ret4 - math_floor_ret9 - 2 * math_floor_ret8;
    end;

    local v65 = math_max_ret;

    while math_max_ret2 < v65 and v64 < TextService:GetTextSize(v63, v65, Highway, Vector2.new(100000, 100000)).X do
        v65 = v65 - 1;
    end;

    u6.TextSize = v65;
    u6.Text = v63;
end;

local function makeBox() -- Line: 382
    -- upvalues: Players (copy), u5 (ref), math_floor_ret (copy), math_floor_ret2 (copy), TileScale (copy), Color3_fromRGB_ret (copy), math_floor_ret3 (copy), u6 (ref), math_floor_ret4 (copy), math_floor_ret9 (copy), Color3_fromRGB_ret2 (copy), Highway (copy), math_max_ret (copy), Color3_fromRGB_ret3 (copy), math_floor_ret5 (copy), Color3_fromRGB_ret4 (copy), math_max_ret3 (copy), Translate (copy), math_floor_ret10 (copy), u1 (copy)
    local ScreenGui = Players.LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("ScreenGui");

    if not ScreenGui then
        return nil;
    end;

    local v66 = ScreenGui:FindFirstChild("UnderPopUpFrame", true) or ScreenGui;
    u5 = Instance.new("Frame");
    u5.Name = "SlotSwapperBox";
    u5.AnchorPoint = Vector2.new(0.5, 1);
    u5.Size = UDim2.new(0, math_floor_ret, 0, math_floor_ret2);
    u5.Position = UDim2.new(0.5, 0, 1, math_floor_ret2 + math.floor(20 * TileScale + 0.5));
    u5.BackgroundColor3 = Color3_fromRGB_ret;
    u5.BorderSizePixel = 0;
    u5.Active = true;
    u5.Visible = false;
    u5.Parent = v66;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret3);
    UICorner.Parent = u5;
    u6 = Instance.new("TextLabel");
    u6.Name = "Message";
    u6.Position = UDim2.new(0, math_floor_ret4, 0, math_floor_ret4);
    u6.Size = UDim2.new(1, -(3 * math_floor_ret4 + math_floor_ret9), 1, -(2 * math_floor_ret4));
    u6.BackgroundColor3 = Color3_fromRGB_ret2;
    u6.BorderSizePixel = 0;
    u6.Font = Highway;
    u6.TextSize = math_max_ret;
    u6.TextColor3 = Color3_fromRGB_ret3;
    u6.Text = "";
    u6.AutoLocalize = false;
    u6.Parent = u5;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, math_floor_ret5);
    UICorner2.Parent = u6;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "CancelButton";
    TextButton.AnchorPoint = Vector2.new(1, 0);
    TextButton.Position = UDim2.new(1, -math_floor_ret4, 0, math_floor_ret4);
    TextButton.Size = UDim2.new(0, math_floor_ret9, 1, -(2 * math_floor_ret4));
    TextButton.BackgroundColor3 = Color3_fromRGB_ret4;
    TextButton.BorderSizePixel = 0;
    TextButton.Font = Highway;
    TextButton.TextSize = math_max_ret3;
    TextButton.TextColor3 = Color3_fromRGB_ret3;
    TextButton.AutoLocalize = false;
    TextButton.Text = Translate("Cancel");
    TextButton.Parent = u5;
    local UICorner3 = Instance.new("UICorner");
    UICorner3.CornerRadius = UDim.new(0, math_floor_ret10);
    UICorner3.Parent = TextButton;
    TextButton.MouseButton1Click:Connect(function() -- Line: 432
        -- upvalues: u1 (ref)
        u1.Cancel();
    end);

    return u5;
end;

local function showBox() -- Line: 440
    -- upvalues: u5 (ref), makeBox (copy), math_floor_ret2 (copy), TileScale (copy), math_floor_ret12 (copy)
    if not (u5 or makeBox()) then
        return;
    end;

    if not u5.Visible then
        u5.Position = UDim2.new(0.5, 0, 1, math_floor_ret2 + math.floor(20 * TileScale + 0.5));
        u5.Visible = true;
    end;

    u5:TweenPosition(UDim2.new(0.5, 0, 1, -math_floor_ret12), "Out", "Back", 0.25, true);
end;

local function hideBox() -- Line: 455
    -- upvalues: u5 (ref), u10 (ref), math_floor_ret2 (copy), TileScale (copy), u7 (ref)
    if not (u5 and u5.Visible) then
        return;
    end;

    local u67 = u10;
    u5:TweenPosition(UDim2.new(0.5, 0, 1, math_floor_ret2 + math.floor(20 * TileScale + 0.5)), "Out", "Quad", 0.1, true, function() -- Line: 461
        -- upvalues: u10 (ref), u67 (copy), u7 (ref), u5 (ref)
        if u10 == u67 and not u7 then
            u5.Visible = false;
        end;
    end);
end;

local function stop() -- Line: 474
    -- upvalues: u7 (ref), u8 (ref), u9 (ref), u10 (ref), u16 (ref), u15 (ref), unlightCell (copy), u11 (ref), getCellModel (copy), u12 (ref), u13 (ref), u14 (ref), u5 (ref), math_floor_ret2 (copy), TileScale (copy)
    u7 = false;
    u8 = false;
    u9 = false;
    u10 = u10 + 1;

    for _, v in ipairs(u16) do
        v:Disconnect();
    end;

    u16 = {};

    if u15 then
        unlightCell(u15);
        u15 = nil;
    end;

    if u11 then
        unlightCell(getCellModel(u11, u12));
    end;

    if u13 then
        unlightCell(getCellModel(u13, u14));
    end;

    u11 = nil;
    u12 = nil;
    u13 = nil;
    u14 = nil;

    if u5 then
        if not u5.Visible then
            return;
        end;

        local u68 = u10;
        u5:TweenPosition(UDim2.new(0.5, 0, 1, math_floor_ret2 + math.floor(20 * TileScale + 0.5)), "Out", "Quad", 0.1, true, function() -- Line: 461
            -- upvalues: u10 (ref), u68 (copy), u7 (ref), u5 (ref)
            if u10 == u68 and not u7 then
                u5.Visible = false;
            end;
        end);
    end;
end;

local function askAndSwap() -- Line: 497
    -- upvalues: u10 (ref), u11 (ref), u12 (ref), u13 (ref), u14 (ref), u8 (ref), confirmText (copy), u7 (ref), unlightCell (copy), getCellModel (copy), SlotSwapper (copy), u9 (ref), Events (copy), stop (copy)
    local v69 = u10;
    local u70 = u11;
    local u71 = u12;
    local u72 = u13;
    local u73 = u14;
    u8 = true;
    local v74 = require(game.ReplicatedStorage.Gui.QuestionBox).Ask(confirmText(u70, u71, u72, u73), true);

    if v74 then
        local success, result = pcall(function() -- Line: 512
            -- upvalues: u70 (copy), u71 (copy), u72 (copy), u73 (copy)
            return require(game.ReplicatedStorage.Gui.HiveComboWarning).Confirm(u70, u71, u72, u73);
        end);

        if success and not result then
            v74 = false;
        end;
    end;

    if u10 ~= v69 or not u7 then
        return;
    end;

    if not v74 then
        unlightCell(getCellModel(u72, u73));
        u13 = nil;
        u14 = nil;
        u8 = false;

        return;
    end;

    local ClientCheck = require(game.ReplicatedStorage.HiveReach).ClientCheck;
    local v75 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);

    if not ClientCheck("use " .. (v75 and v75.DisplayName or SlotSwapper.ItemName)) then
        unlightCell(getCellModel(u72, u73));
        u13 = nil;
        u14 = nil;
        u8 = false;

        return;
    end;

    u9 = true;
    unlightCell(getCellModel(u70, u71));
    unlightCell(getCellModel(u72, u73));
    local u76 = nil;
    local u77 = nil;
    local u78 = nil;
    local u79 = nil;
    local success, result = pcall(function() -- Line: 547
        -- upvalues: u76 (ref), u77 (ref), u78 (ref), u79 (ref), Events (ref), SlotSwapper (ref), u70 (copy), u71 (copy), u72 (copy), u73 (copy)
        local v80, v81, v82, v83 = Events.ClientCall(SlotSwapper.EventName, u70, u71, u72, u73);
        u76 = v80;
        u77 = v81;
        u78 = v82;
        u79 = v83;
    end);

    if not success then
        warn("Slot-Swapper: " .. tostring(result));
    end;

    if u76 == true then
        local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);

        if type(u77) == "number" then
            ClientStatCache:Set({ "Eggs", SlotSwapper.ItemName }, u77);
        end;

        if type(u78) == "table" then
            ClientStatCache:Set("Honeycomb", u78);
        end;

        if type(u79) == "table" then
            ClientStatCache:Set({ "Totals", "EggUses" }, u79);
        end;
    else
        local v84 = u77;

        if v84 == "Rolling" then
            local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
            local string_format = string.format;
            local v85 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
            AlertBoxes:Push(string_format("⚠️ Wait for your Auto-Jelly to finish first.", v85 and v85.DisplayName or SlotSwapper.ItemName), nil, "Red");
        elseif v84 == "Challenge" then
            local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
            local string_format = string.format;
            local v86 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
            AlertBoxes:Push(string_format("Cannot use %s in this challenge", v86 and v86.DisplayName or SlotSwapper.ItemName), nil, "Red");
        elseif v84 == "Place" then
            local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
            local string_format = string.format;
            local v87 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
            AlertBoxes:Push(string_format("Cannot use %s in the Hive Hub", v87 and v87.DisplayName or SlotSwapper.ItemName), nil, "Red");
        elseif v84 == "NoHive" then
            local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
            local string_format = string.format;
            local v88 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
            AlertBoxes:Push(string_format("Claim a hive to use %s", v88 and v88.DisplayName or SlotSwapper.ItemName), nil, "Red");
        elseif v84 == "NoItem" then
            local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
            local string_format = string.format;
            local v89 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
            AlertBoxes:Push(string_format("You don\'t have any %ss", v89 and v89.DisplayName or SlotSwapper.ItemName), nil, "Red");
        elseif v84 == "Far" then
            local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
            local string_format = string.format;
            local v90 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
            AlertBoxes:Push(string_format("Cannot use %s away from your hive", v90 and v90.DisplayName or SlotSwapper.ItemName), nil, "Red");
        else
            local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
            local string_format = string.format;
            local v91 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
            AlertBoxes:Push(string_format("Those slots can\'t be swapped", v91 and v91.DisplayName or SlotSwapper.ItemName), nil, "Red");
        end;
    end;

    if u10 == v69 and u7 then
        stop();
    end;
end;

local function onPress() -- Line: 598
    -- upvalues: u7 (ref), u8 (ref), Players (copy), canChoose (copy), u11 (ref), u12 (ref), u17 (ref), setMessage (copy), unlightCell (copy), u13 (ref), u14 (ref), askAndSwap (copy)
    if not u7 or u8 then
        return;
    end;

    local Mouse = Players.LocalPlayer:GetMouse();
    local v92;

    if Mouse then
        Mouse.TargetFilter = game.Workspace:FindFirstChild("Bees");
        v92 = require(game.ReplicatedStorage.HoneycombTools).PartToCellModel(Mouse.Target);
    else
        v92 = nil;
    end;

    if not v92 then
        return;
    end;

    local Value = v92.CellX.Value;
    local Value2 = v92.CellY.Value;

    if not canChoose(Value, Value2) then
        return;
    end;

    if not u11 then
        u11 = Value;
        u12 = Value2;
        u17 = os.clock();
        setMessage("Select the second slot");

        return;
    end;

    if Value ~= u11 or Value2 ~= u12 then
        u13 = Value;
        u14 = Value2;
        askAndSwap();

        return;
    end;

    unlightCell(v92);
    u11 = nil;
    u12 = nil;
    setMessage("Select the first slot");
end;

function u1.IsSelecting() -- Line: 636
    -- upvalues: u7 (ref)
    return u7;
end;

function u1.Cancel() -- Line: 641
    -- upvalues: u7 (ref), u8 (ref), stop (copy)
    if not u7 then
        return;
    end;

    if u8 then
        return;
    end;

    stop();
end;

function u1.Begin(p93, p94) -- Line: 648
    -- upvalues: SlotSwapper (copy), u8 (ref), u7 (ref), u15 (ref), unlightCell (copy), u11 (ref), getCellModel (copy), u12 (ref), u13 (ref), u14 (ref), u10 (ref), canChoose (copy), u17 (ref), u5 (ref), makeBox (copy), math_floor_ret2 (copy), TileScale (copy), math_floor_ret12 (copy), setMessage (copy), Players (copy), u16 (ref), onPress (copy), stop (copy), RunService (copy), updateLights (copy), UserInputService (copy), u1 (copy)
    if not SlotSwapper.Enabled then
        return;
    end;

    if u8 then
        return;
    end;

    local PlaceInfo = require(game.ReplicatedFirst.PlaceInfo);

    if PlaceInfo.IsHiveHub then
        local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
        local string_format = string.format;
        local v95 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
        AlertBoxes:Push(string_format("Cannot use %s in the Hive Hub", v95 and v95.DisplayName or SlotSwapper.ItemName), nil, "Red");

        return;
    end;

    if PlaceInfo.IsClassicMinigame then
        local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
        local string_format = string.format;
        local v96 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
        AlertBoxes:Push(string_format("Cannot use %s in this challenge", v96 and v96.DisplayName or SlotSwapper.ItemName), nil, "Red");

        return;
    end;

    local v97 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v97 then
        return;
    end;

    if require(game.ReplicatedStorage.StatTools).CheckIfRoboBearChallengeIsActive(v97) then
        local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
        local string_format = string.format;
        local v98 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
        AlertBoxes:Push(string_format("Cannot use %s in this challenge", v98 and v98.DisplayName or SlotSwapper.ItemName), nil, "Red");

        return;
    end;

    if not require(game.ReplicatedStorage.HoneycombTools).GetLocalPlayerHoneycomb() then
        local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
        local string_format = string.format;
        local v99 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
        AlertBoxes:Push(string_format("Claim a hive to use %s", v99 and v99.DisplayName or SlotSwapper.ItemName), nil, "Red");

        return;
    end;

    local v100 = v97.Eggs and v97.Eggs[SlotSwapper.ItemName];

    if type(v100) ~= "number" or v100 < 1 then
        local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
        local string_format = string.format;
        local v101 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
        AlertBoxes:Push(string_format("You don\'t have any %ss", v101 and v101.DisplayName or SlotSwapper.ItemName), nil, "Red");

        return;
    end;

    local ClientCheck = require(game.ReplicatedStorage.HiveReach).ClientCheck;
    local v102 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);

    if not ClientCheck("use " .. (v102 and v102.DisplayName or SlotSwapper.ItemName)) then
        return;
    end;

    if u7 then
        if u15 then
            unlightCell(u15);
            u15 = nil;
        end;

        if u11 then
            unlightCell(getCellModel(u11, u12));
        end;

        if u13 then
            unlightCell(getCellModel(u13, u14));
        end;

        u11 = nil;
        u12 = nil;
        u13 = nil;
        u14 = nil;
    end;

    u10 = u10 + 1;

    if type(p93) == "number" and (type(p94) == "number" and canChoose(p93, p94)) then
        u11 = p93;
        u12 = p94;
        u17 = os.clock();
    end;

    if u5 or makeBox() then
        if not u5.Visible then
            u5.Position = UDim2.new(0.5, 0, 1, math_floor_ret2 + math.floor(20 * TileScale + 0.5));
            u5.Visible = true;
        end;

        u5:TweenPosition(UDim2.new(0.5, 0, 1, -math_floor_ret12), "Out", "Back", 0.25, true);
    end;

    if not u5 then
        return;
    end;

    setMessage(u11 and "Select the second slot" or "Select the first slot");

    if not u7 then
        u7 = true;
        local Button1Down = Players.LocalPlayer:GetMouse().Button1Down;
        table.insert(u16, Button1Down:Connect(function() -- Line: 722
            -- upvalues: onPress (ref), stop (ref)
            local success, result = pcall(onPress);

            if not success then
                warn("Slot-Swapper: " .. tostring(result));
                stop();
            end;
        end));
        table.insert(u16, RunService.RenderStepped:Connect(function() -- Line: 730
            -- upvalues: updateLights (ref), stop (ref)
            local success, result = pcall(updateLights);

            if not success then
                warn("Slot-Swapper: " .. tostring(result));
                stop();
            end;
        end));
        table.insert(u16, UserInputService.InputBegan:Connect(function(p103) -- Line: 739
            -- upvalues: u1 (ref)
            if p103.KeyCode == Enum.KeyCode.ButtonB then
                u1.Cancel();
            end;
        end));
    end;
end;

return u1;