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

local function px(p2) -- Line: 73
    -- upvalues: TileScale (copy)
    return math.floor(p2 * TileScale + 0.5);
end;

local function textPx(p3) -- Line: 77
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
local u4 = nil;
local u5 = nil;
local u6 = false;
local u7 = false;
local u8 = false;
local u9 = 0;
local u10 = nil;
local u11 = nil;
local u12 = nil;
local u13 = nil;
local u14 = nil;
local u15 = {};

local function getStats() -- Line: 137
    return require(game.ReplicatedStorage.ClientStatCache):Get();
end;

local function itemDisplayName() -- Line: 142
    -- upvalues: SlotSwapper (copy)
    local v16 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);

    return v16 and v16.DisplayName or SlotSwapper.ItemName;
end;

local function alert(p17) -- Line: 148
    -- upvalues: SlotSwapper (copy)
    local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
    local string_format = string.format;
    local v18 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
    AlertBoxes:Push(string_format(p17, v18 and v18.DisplayName or SlotSwapper.ItemName), nil, "Red");
end;

local function addCorner(p19, p20) -- Line: 153
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p20);
    UICorner.Parent = p19;

    return UICorner;
end;

local function getHive() -- Line: 160
    return require(game.ReplicatedStorage.HoneycombTools).GetLocalPlayerHoneycomb();
end;

local function getCellModel(p21, p22) -- Line: 165
    local LocalPlayerHoneycomb = require(game.ReplicatedStorage.HoneycombTools).GetLocalPlayerHoneycomb();

    if LocalPlayerHoneycomb then
        return LocalPlayerHoneycomb.Cells:FindFirstChild("C" .. p21 .. "," .. p22);
    end;

    return nil;
end;

local function getTargetCellModel() -- Line: 171
    -- upvalues: Players (copy)
    local Mouse = Players.LocalPlayer:GetMouse();

    if not Mouse then
        return nil;
    end;

    Mouse.TargetFilter = game.Workspace:FindFirstChild("Bees");

    return require(game.ReplicatedStorage.HoneycombTools).PartToCellModel(Mouse.Target);
end;

local function canChoose(p23, p24) -- Line: 185
    -- upvalues: u10 (ref), u11 (ref), SlotSwapper (copy)
    local v25 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v25 then
        return false;
    end;

    if u10 then
        return p23 == u10 and p24 == u11 and true or SlotSwapper.Check(v25.Honeycomb, v25.UnlockedCells, u10, u11, p23, p24) == true;
    end;

    return SlotSwapper.CanChoose(v25.Honeycomb, v25.UnlockedCells, p23, p24);
end;

local function lightCell(p26, p27) -- Line: 205
    if not (p26 and p26.Parent) then
        return;
    end;

    local Backplate = p26:FindFirstChild("Backplate");

    if not Backplate then
        return;
    end;

    Backplate.Transparency = 0;
    Backplate.Material = "Neon";
    Backplate.Color = p27;
end;

local function unlightCell(p28) -- Line: 214
    if not (p28 and p28.Parent) then
        return;
    end;

    local Backplate = p28:FindFirstChild("Backplate");
    local CellType = p28:FindFirstChild("CellType");

    if not (Backplate and CellType) then
        return;
    end;

    local HCCellTypes = require(game.ReplicatedStorage.HCCellTypes);
    Backplate.Material = "Plastic";
    Backplate.Transparency = HCCellTypes:GetTransparency(CellType.Value);
    Backplate.Color = HCCellTypes:GetColor(CellType.Value);
end;

local function isChosenCell(p29) -- Line: 226
    -- upvalues: u10 (ref), u11 (ref), u12 (ref), u13 (ref)
    if not p29 then
        return false;
    end;

    local Value = p29.CellX.Value;
    local Value2 = p29.CellY.Value;
    local v30;

    if Value == u10 and Value2 == u11 then
        v30 = true;
    elseif Value == u12 then
        v30 = Value2 == u13;
    else
        v30 = false;
    end;

    return v30;
end;

local function updateLights() -- Line: 232
    -- upvalues: u7 (ref), Players (copy), u14 (ref), u10 (ref), u11 (ref), u12 (ref), u13 (ref), unlightCell (copy), canChoose (copy), Color2 (copy), Color4 (copy), u8 (ref), Color (copy)
    local v31;

    if u7 then
        v31 = nil;
    else
        local Mouse = Players.LocalPlayer:GetMouse();

        if Mouse then
            Mouse.TargetFilter = game.Workspace:FindFirstChild("Bees");
            v31 = require(game.ReplicatedStorage.HoneycombTools).PartToCellModel(Mouse.Target);
        else
            v31 = nil;
        end;
    end;

    if v31 ~= u14 then
        if u14 then
            local v32 = u14;
            local v33;

            if v32 then
                local Value = v32.CellX.Value;
                local Value2 = v32.CellY.Value;

                if Value == u10 and Value2 == u11 then
                    v33 = true;
                elseif Value == u12 then
                    v33 = Value2 == u13;
                else
                    v33 = false;
                end;
            else
                v33 = false;
            end;

            if not v33 then
                unlightCell(u14);
            end;
        end;

        u14 = v31;
    end;

    if u14 then
        local v34 = u14;
        local v35;

        if v34 then
            local Value = v34.CellX.Value;
            local Value2 = v34.CellY.Value;

            if Value == u10 and Value2 == u11 then
                v35 = true;
            elseif Value == u12 then
                v35 = Value2 == u13;
            else
                v35 = false;
            end;
        else
            v35 = false;
        end;

        if not v35 then
            local v36 = u14;
            local v37;

            if canChoose(u14.CellX.Value, u14.CellY.Value) then
                v37 = Color2;
            else
                v37 = Color4;
            end;

            local v38 = v36 and (v36.Parent and v36:FindFirstChild("Backplate"));

            if v38 then
                v38.Transparency = 0;
                v38.Material = "Neon";
                v38.Color = v37;
            end;
        end;
    end;

    if u8 then
        return;
    end;

    if u10 then
        local v39 = u10;
        local v40 = u11;
        local LocalPlayerHoneycomb = require(game.ReplicatedStorage.HoneycombTools).GetLocalPlayerHoneycomb();
        local v41;

        if LocalPlayerHoneycomb then
            v41 = LocalPlayerHoneycomb.Cells:FindFirstChild("C" .. v39 .. "," .. v40);
        else
            v41 = nil;
        end;

        local v42 = Color;
        local v43 = v41 and (v41.Parent and v41:FindFirstChild("Backplate"));

        if v43 then
            v43.Transparency = 0;
            v43.Material = "Neon";
            v43.Color = v42;
        end;
    end;

    if u12 then
        local v44 = u12;
        local v45 = u13;
        local LocalPlayerHoneycomb = require(game.ReplicatedStorage.HoneycombTools).GetLocalPlayerHoneycomb();
        local v46;

        if LocalPlayerHoneycomb then
            v46 = LocalPlayerHoneycomb.Cells:FindFirstChild("C" .. v44 .. "," .. v45);
        else
            v46 = nil;
        end;

        local v47 = Color;

        if v46 then
            if not v46.Parent then
                return;
            end;

            local Backplate = v46:FindFirstChild("Backplate");

            if not Backplate then
                return;
            end;

            Backplate.Transparency = 0;
            Backplate.Material = "Neon";
            Backplate.Color = v47;
        end;
    end;
end;

local function clearLights() -- Line: 267
    -- upvalues: u14 (ref), unlightCell (copy), u10 (ref), getCellModel (copy), u11 (ref), u12 (ref), u13 (ref)
    if u14 then
        unlightCell(u14);
        u14 = nil;
    end;

    if u10 then
        unlightCell(getCellModel(u10, u11));
    end;

    if u12 then
        unlightCell(getCellModel(u12, u13));
    end;
end;

local function shownPosition() -- Line: 286
    -- upvalues: math_floor_ret12 (copy)
    return UDim2.new(0.5, 0, 1, -math_floor_ret12);
end;

local function hiddenPosition() -- Line: 290
    -- upvalues: math_floor_ret2 (copy), TileScale (copy)
    return UDim2.new(0.5, 0, 1, math_floor_ret2 + math.floor(20 * TileScale + 0.5));
end;

local function setMessage(p48) -- Line: 295
    -- upvalues: u5 (ref), Translate (copy), math_floor_ret8 (copy), math_floor_ret (copy), math_floor_ret4 (copy), math_floor_ret9 (copy), math_max_ret (copy), math_max_ret2 (copy), TextService (copy), Highway (copy)
    if not u5 then
        return;
    end;

    local v49 = Translate(p48);
    local v50 = u5.AbsoluteSize.X - 2 * math_floor_ret8;

    if v50 <= 0 then
        v50 = math_floor_ret - 3 * math_floor_ret4 - math_floor_ret9 - 2 * math_floor_ret8;
    end;

    local v51 = math_max_ret;

    while math_max_ret2 < v51 and v50 < TextService:GetTextSize(v49, v51, Highway, Vector2.new(100000, 100000)).X do
        v51 = v51 - 1;
    end;

    u5.TextSize = v51;
    u5.Text = v49;
end;

local function makeBox() -- Line: 318
    -- upvalues: Players (copy), u4 (ref), math_floor_ret (copy), math_floor_ret2 (copy), TileScale (copy), Color3_fromRGB_ret (copy), math_floor_ret3 (copy), u5 (ref), math_floor_ret4 (copy), math_floor_ret9 (copy), Color3_fromRGB_ret2 (copy), Highway (copy), math_max_ret (copy), Color3_fromRGB_ret3 (copy), math_floor_ret5 (copy), Color3_fromRGB_ret4 (copy), math_max_ret3 (copy), Translate (copy), math_floor_ret10 (copy), u1 (copy)
    local ScreenGui = Players.LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("ScreenGui");

    if not ScreenGui then
        return nil;
    end;

    local v52 = ScreenGui:FindFirstChild("UnderPopUpFrame", true) or ScreenGui;
    u4 = Instance.new("Frame");
    u4.Name = "SlotSwapperBox";
    u4.AnchorPoint = Vector2.new(0.5, 1);
    u4.Size = UDim2.new(0, math_floor_ret, 0, math_floor_ret2);
    u4.Position = UDim2.new(0.5, 0, 1, math_floor_ret2 + math.floor(20 * TileScale + 0.5));
    u4.BackgroundColor3 = Color3_fromRGB_ret;
    u4.BorderSizePixel = 0;
    u4.Active = true;
    u4.Visible = false;
    u4.Parent = v52;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret3);
    UICorner.Parent = u4;
    u5 = Instance.new("TextLabel");
    u5.Name = "Message";
    u5.Position = UDim2.new(0, math_floor_ret4, 0, math_floor_ret4);
    u5.Size = UDim2.new(1, -(3 * math_floor_ret4 + math_floor_ret9), 1, -(2 * math_floor_ret4));
    u5.BackgroundColor3 = Color3_fromRGB_ret2;
    u5.BorderSizePixel = 0;
    u5.Font = Highway;
    u5.TextSize = math_max_ret;
    u5.TextColor3 = Color3_fromRGB_ret3;
    u5.Text = "";
    u5.AutoLocalize = false;
    u5.Parent = u4;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, math_floor_ret5);
    UICorner2.Parent = u5;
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
    TextButton.Parent = u4;
    local UICorner3 = Instance.new("UICorner");
    UICorner3.CornerRadius = UDim.new(0, math_floor_ret10);
    UICorner3.Parent = TextButton;
    TextButton.MouseButton1Click:Connect(function() -- Line: 368
        -- upvalues: u1 (ref)
        u1.Cancel();
    end);

    return u4;
end;

local function showBox() -- Line: 376
    -- upvalues: u4 (ref), makeBox (copy), math_floor_ret2 (copy), TileScale (copy), math_floor_ret12 (copy)
    if not (u4 or makeBox()) then
        return;
    end;

    if not u4.Visible then
        u4.Position = UDim2.new(0.5, 0, 1, math_floor_ret2 + math.floor(20 * TileScale + 0.5));
        u4.Visible = true;
    end;

    u4:TweenPosition(UDim2.new(0.5, 0, 1, -math_floor_ret12), "Out", "Back", 0.25, true);
end;

local function hideBox() -- Line: 391
    -- upvalues: u4 (ref), u9 (ref), math_floor_ret2 (copy), TileScale (copy), u6 (ref)
    if not (u4 and u4.Visible) then
        return;
    end;

    local u53 = u9;
    u4:TweenPosition(UDim2.new(0.5, 0, 1, math_floor_ret2 + math.floor(20 * TileScale + 0.5)), "Out", "Quad", 0.1, true, function() -- Line: 397
        -- upvalues: u9 (ref), u53 (copy), u6 (ref), u4 (ref)
        if u9 == u53 and not u6 then
            u4.Visible = false;
        end;
    end);
end;

local function stop() -- Line: 410
    -- upvalues: u6 (ref), u7 (ref), u8 (ref), u9 (ref), u15 (ref), u14 (ref), unlightCell (copy), u10 (ref), getCellModel (copy), u11 (ref), u12 (ref), u13 (ref), u4 (ref), math_floor_ret2 (copy), TileScale (copy)
    u6 = false;
    u7 = false;
    u8 = false;
    u9 = u9 + 1;

    for _, v in ipairs(u15) do
        v:Disconnect();
    end;

    u15 = {};

    if u14 then
        unlightCell(u14);
        u14 = nil;
    end;

    if u10 then
        unlightCell(getCellModel(u10, u11));
    end;

    if u12 then
        unlightCell(getCellModel(u12, u13));
    end;

    u10 = nil;
    u11 = nil;
    u12 = nil;
    u13 = nil;

    if u4 then
        if not u4.Visible then
            return;
        end;

        local u54 = u9;
        u4:TweenPosition(UDim2.new(0.5, 0, 1, math_floor_ret2 + math.floor(20 * TileScale + 0.5)), "Out", "Quad", 0.1, true, function() -- Line: 397
            -- upvalues: u9 (ref), u54 (copy), u6 (ref), u4 (ref)
            if u9 == u54 and not u6 then
                u4.Visible = false;
            end;
        end);
    end;
end;

local function askAndSwap() -- Line: 433
    -- upvalues: u9 (ref), u10 (ref), u11 (ref), u12 (ref), u13 (ref), u7 (ref), u6 (ref), unlightCell (copy), getCellModel (copy), SlotSwapper (copy), u8 (ref), Events (copy), stop (copy)
    local v55 = u9;
    local u56 = u10;
    local u57 = u11;
    local u58 = u12;
    local u59 = u13;
    u7 = true;
    local v60 = require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Swap these two slots?", true);

    if v60 then
        local success, result = pcall(function() -- Line: 448
            -- upvalues: u56 (copy), u57 (copy), u58 (copy), u59 (copy)
            return require(game.ReplicatedStorage.Gui.HiveComboWarning).Confirm(u56, u57, u58, u59);
        end);

        if success and not result then
            v60 = false;
        end;
    end;

    if u9 ~= v55 or not u6 then
        return;
    end;

    if not v60 then
        unlightCell(getCellModel(u58, u59));
        u12 = nil;
        u13 = nil;
        u7 = false;

        return;
    end;

    local ClientCheck = require(game.ReplicatedStorage.HiveReach).ClientCheck;
    local v61 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);

    if not ClientCheck("use " .. (v61 and v61.DisplayName or SlotSwapper.ItemName)) then
        unlightCell(getCellModel(u58, u59));
        u12 = nil;
        u13 = nil;
        u7 = false;

        return;
    end;

    u8 = true;
    unlightCell(getCellModel(u56, u57));
    unlightCell(getCellModel(u58, u59));
    local u62 = nil;
    local u63 = nil;
    local u64 = nil;
    local u65 = nil;
    local success, result = pcall(function() -- Line: 483
        -- upvalues: u62 (ref), u63 (ref), u64 (ref), u65 (ref), Events (ref), SlotSwapper (ref), u56 (copy), u57 (copy), u58 (copy), u59 (copy)
        local v66, v67, v68, v69 = Events.ClientCall(SlotSwapper.EventName, u56, u57, u58, u59);
        u62 = v66;
        u63 = v67;
        u64 = v68;
        u65 = v69;
    end);

    if not success then
        warn("Slot-Swapper: " .. tostring(result));
    end;

    if u62 == true then
        local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);

        if type(u63) == "number" then
            ClientStatCache:Set({ "Eggs", SlotSwapper.ItemName }, u63);
        end;

        if type(u64) == "table" then
            ClientStatCache:Set("Honeycomb", u64);
        end;

        if type(u65) == "table" then
            ClientStatCache:Set({ "Totals", "EggUses" }, u65);
        end;
    else
        local v70 = u63;

        if v70 == "Rolling" then
            local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
            local string_format = string.format;
            local v71 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
            AlertBoxes:Push(string_format("⚠️ Wait for your Auto-Jelly to finish first.", v71 and v71.DisplayName or SlotSwapper.ItemName), nil, "Red");
        elseif v70 == "Challenge" then
            local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
            local string_format = string.format;
            local v72 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
            AlertBoxes:Push(string_format("Cannot use %s in this challenge", v72 and v72.DisplayName or SlotSwapper.ItemName), nil, "Red");
        elseif v70 == "Place" then
            local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
            local string_format = string.format;
            local v73 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
            AlertBoxes:Push(string_format("Cannot use %s in the Hive Hub", v73 and v73.DisplayName or SlotSwapper.ItemName), nil, "Red");
        elseif v70 == "NoHive" then
            local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
            local string_format = string.format;
            local v74 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
            AlertBoxes:Push(string_format("Claim a hive to use %s", v74 and v74.DisplayName or SlotSwapper.ItemName), nil, "Red");
        elseif v70 == "NoItem" then
            local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
            local string_format = string.format;
            local v75 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
            AlertBoxes:Push(string_format("You don\'t have any %ss", v75 and v75.DisplayName or SlotSwapper.ItemName), nil, "Red");
        elseif v70 == "Far" then
            local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
            local string_format = string.format;
            local v76 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
            AlertBoxes:Push(string_format("Cannot use %s away from your hive", v76 and v76.DisplayName or SlotSwapper.ItemName), nil, "Red");
        else
            local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
            local string_format = string.format;
            local v77 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
            AlertBoxes:Push(string_format("Those slots can\'t be swapped", v77 and v77.DisplayName or SlotSwapper.ItemName), nil, "Red");
        end;
    end;

    if u9 == v55 and u6 then
        stop();
    end;
end;

local function onPress() -- Line: 534
    -- upvalues: u6 (ref), u7 (ref), Players (copy), canChoose (copy), u10 (ref), u11 (ref), setMessage (copy), unlightCell (copy), u12 (ref), u13 (ref), askAndSwap (copy)
    if not u6 or u7 then
        return;
    end;

    local Mouse = Players.LocalPlayer:GetMouse();
    local v78;

    if Mouse then
        Mouse.TargetFilter = game.Workspace:FindFirstChild("Bees");
        v78 = require(game.ReplicatedStorage.HoneycombTools).PartToCellModel(Mouse.Target);
    else
        v78 = nil;
    end;

    if not v78 then
        return;
    end;

    local Value = v78.CellX.Value;
    local Value2 = v78.CellY.Value;

    if not canChoose(Value, Value2) then
        return;
    end;

    if not u10 then
        u10 = Value;
        u11 = Value2;
        setMessage("Select the second slot");

        return;
    end;

    if Value ~= u10 or Value2 ~= u11 then
        u12 = Value;
        u13 = Value2;
        askAndSwap();

        return;
    end;

    unlightCell(v78);
    u10 = nil;
    u11 = nil;
    setMessage("Select the first slot");
end;

function u1.IsSelecting() -- Line: 571
    -- upvalues: u6 (ref)
    return u6;
end;

function u1.Cancel() -- Line: 576
    -- upvalues: u6 (ref), u7 (ref), stop (copy)
    if not u6 then
        return;
    end;

    if u7 then
        return;
    end;

    stop();
end;

function u1.Begin(p79, p80) -- Line: 583
    -- upvalues: SlotSwapper (copy), u7 (ref), u6 (ref), u14 (ref), unlightCell (copy), u10 (ref), getCellModel (copy), u11 (ref), u12 (ref), u13 (ref), u9 (ref), canChoose (copy), u4 (ref), makeBox (copy), math_floor_ret2 (copy), TileScale (copy), math_floor_ret12 (copy), setMessage (copy), Players (copy), u15 (ref), onPress (copy), stop (copy), RunService (copy), updateLights (copy), UserInputService (copy), u1 (copy)
    if not SlotSwapper.Enabled then
        return;
    end;

    if u7 then
        return;
    end;

    local PlaceInfo = require(game.ReplicatedFirst.PlaceInfo);

    if PlaceInfo.IsHiveHub then
        local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
        local string_format = string.format;
        local v81 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
        AlertBoxes:Push(string_format("Cannot use %s in the Hive Hub", v81 and v81.DisplayName or SlotSwapper.ItemName), nil, "Red");

        return;
    end;

    if PlaceInfo.IsClassicMinigame then
        local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
        local string_format = string.format;
        local v82 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
        AlertBoxes:Push(string_format("Cannot use %s in this challenge", v82 and v82.DisplayName or SlotSwapper.ItemName), nil, "Red");

        return;
    end;

    local v83 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v83 then
        return;
    end;

    if require(game.ReplicatedStorage.StatTools).CheckIfRoboBearChallengeIsActive(v83) then
        local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
        local string_format = string.format;
        local v84 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
        AlertBoxes:Push(string_format("Cannot use %s in this challenge", v84 and v84.DisplayName or SlotSwapper.ItemName), nil, "Red");

        return;
    end;

    if not require(game.ReplicatedStorage.HoneycombTools).GetLocalPlayerHoneycomb() then
        local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
        local string_format = string.format;
        local v85 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
        AlertBoxes:Push(string_format("Claim a hive to use %s", v85 and v85.DisplayName or SlotSwapper.ItemName), nil, "Red");

        return;
    end;

    local v86 = v83.Eggs and v83.Eggs[SlotSwapper.ItemName];

    if type(v86) ~= "number" or v86 < 1 then
        local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
        local string_format = string.format;
        local v87 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);
        AlertBoxes:Push(string_format("You don\'t have any %ss", v87 and v87.DisplayName or SlotSwapper.ItemName), nil, "Red");

        return;
    end;

    local ClientCheck = require(game.ReplicatedStorage.HiveReach).ClientCheck;
    local v88 = require(game.ReplicatedStorage.EggTypes).Get(SlotSwapper.ItemName);

    if not ClientCheck("use " .. (v88 and v88.DisplayName or SlotSwapper.ItemName)) then
        return;
    end;

    if u6 then
        if u14 then
            unlightCell(u14);
            u14 = nil;
        end;

        if u10 then
            unlightCell(getCellModel(u10, u11));
        end;

        if u12 then
            unlightCell(getCellModel(u12, u13));
        end;

        u10 = nil;
        u11 = nil;
        u12 = nil;
        u13 = nil;
    end;

    u9 = u9 + 1;

    if type(p79) == "number" and (type(p80) == "number" and canChoose(p79, p80)) then
        u10 = p79;
        u11 = p80;
    end;

    if u4 or makeBox() then
        if not u4.Visible then
            u4.Position = UDim2.new(0.5, 0, 1, math_floor_ret2 + math.floor(20 * TileScale + 0.5));
            u4.Visible = true;
        end;

        u4:TweenPosition(UDim2.new(0.5, 0, 1, -math_floor_ret12), "Out", "Back", 0.25, true);
    end;

    if not u4 then
        return;
    end;

    setMessage(u10 and "Select the second slot" or "Select the first slot");

    if not u6 then
        u6 = true;
        local Button1Down = Players.LocalPlayer:GetMouse().Button1Down;
        table.insert(u15, Button1Down:Connect(function() -- Line: 656
            -- upvalues: onPress (ref), stop (ref)
            local success, result = pcall(onPress);

            if not success then
                warn("Slot-Swapper: " .. tostring(result));
                stop();
            end;
        end));
        table.insert(u15, RunService.RenderStepped:Connect(function() -- Line: 664
            -- upvalues: updateLights (ref), stop (ref)
            local success, result = pcall(updateLights);

            if not success then
                warn("Slot-Swapper: " .. tostring(result));
                stop();
            end;
        end));
        table.insert(u15, UserInputService.InputBegan:Connect(function(p89) -- Line: 673
            -- upvalues: u1 (ref)
            if p89.KeyCode == Enum.KeyCode.ButtonB then
                u1.Cancel();
            end;
        end));
    end;
end;

return u1;