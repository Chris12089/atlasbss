-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local UserInputService = game:GetService("UserInputService");
local u2 = script.BeequipRow:Clone();
require(game.ReplicatedStorage.ScreenInfo).ResizeGui(u2);

function u1.new(p3, p4, p5) -- Line: 22
    -- upvalues: u1 (copy)
    local v6 = {
        Active = true,
        Gui = nil,
        GuiWasAlive = false,
        MenuManager = nil,
        CachedMods = nil,
        Type = p4 or "Case",
        RowSet = p5,
        File = p3,
        Position = UDim2.new(0, 0, 0, 0)
    };
    setmetatable(v6, u1);

    if p3 then
        v6:UpdateAppearance();
    end;

    return v6;
end;

function u1.IsCaseRow(p7) -- Line: 49
    return p7.Type == "Case";
end;

function u1.RefetchFile(p8, p9) -- Line: 56
end;

local function makeIconDraggable(u10, u11, u12, u13) -- Line: 62
    -- upvalues: u2 (copy), UserInputService (copy)
    local u14 = nil;
    local u15 = 0;
    u10.InputBegan:Connect(function(u16) -- Line: 70
        -- upvalues: u11 (copy), u15 (ref), u10 (copy), u13 (copy), u2 (ref), u12 (copy), UserInputService (ref), u14 (ref)
        if u16.UserInputType == Enum.UserInputType.MouseButton1 or u16.UserInputType == Enum.UserInputType.Touch then
            if u16.UserInputState ~= Enum.UserInputState.Begin then
                return;
            end;

            if u11 then
                u11();
            end;

            local u17 = tick();
            local u18 = true;
            local Position = u16.Position;
            local v19 = u15 + 1;
            u15 = v19;
            local Position2 = u10.Position;
            local u20 = nil;
            local u21 = 0;
            local u22 = nil;
            local u23 = nil;

            if u13.Type == "Case" then
                local v24 = u13.File:ToClientCaseEntry();

                if v24 and v24:IsEquipped() then
                    local BeequipHiveView = require(game.ReplicatedStorage.Beequips.BeequipHiveView);
                    u22 = v24.BX;
                    u23 = v24.BY;
                    BeequipHiveView.HighlightCell(u22, u23);
                end;
            end;

            local function update(p25) -- Line: 121
                -- upvalues: u18 (ref), u20 (ref), Position (copy), u21 (ref), u13 (ref), u10 (ref), Position2 (copy)
                if not u18 then
                    return;
                end;

                if p25 == u20 then
                    return;
                end;

                local v26 = u20 == nil and Vector3.new(0, 0, 0) or p25 - u20;
                u20 = p25;
                local v27 = p25 - Position;
                u21 = u21 + v26.Magnitude;

                if u13.Type ~= "Inbox" then
                    u10.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset + v27.X, Position2.Y.Scale, Position2.Y.Offset + v27.Y);
                end;
            end;

            local u28 = nil;
            u28 = u16.Changed:Connect(function(p29) -- Line: 152
                -- upvalues: u16 (copy), update (copy), u18 (ref), u28 (ref), u21 (ref), u17 (copy), u13 (ref), u22 (ref), u23 (ref), Position2 (copy), u10 (ref), u2 (ref), u12 (ref)
                if u16.UserInputState == Enum.UserInputState.Change then
                    update(u16.Position);

                    return;
                end;

                if u16.UserInputState == Enum.UserInputState.End then
                    u18 = false;
                    u28:Disconnect();
                    local v30 = nil;
                    local v31 = false;

                    if u21 < 8 then
                        if tick() - u17 < 0.2 and (u13 and u13.MenuManager) then
                            local BeequipInspector = u13.MenuManager.BeequipInspector;

                            if BeequipInspector then
                                BeequipInspector:SetBeequipFile(u13.File);
                                BeequipInspector:Toggle();
                                v31 = BeequipInspector.Menu.IsOpen;
                                BeequipInspector:PushHighlightedCell(u22, u23);
                            end;
                        end;
                    else
                        local Offset = u2.Size.Y.Offset;
                        local v32 = u10.Position.Y.Offset - Position2.Y.Offset;
                        local math_abs_ret = math.abs(v32);

                        if Offset < math_abs_ret and u10.Position.X.Offset < u2.Size.X.Offset then
                            v30 = math.floor(math_abs_ret / Offset) * math.sign(v32);
                        end;
                    end;

                    if u22 and not v31 then
                        require(game.ReplicatedStorage.Beequips.BeequipHiveView).UnhighlightCell(u22, u23);
                    end;

                    if u12 then
                        u12(v30);
                    end;
                end;
            end);

            if (UserInputService.MouseEnabled or UserInputService.GamepadEnabled) and u16.UserInputType == Enum.UserInputType.MouseButton1 then
                while u18 and v19 == u15 do
                    if u14 then
                        update(u14.Position);
                    end;

                    task.wait();
                end;
            end;
        end;
    end);
    u10.InputChanged:Connect(function(p33) -- Line: 267
        -- upvalues: u14 (ref)
        if p33.UserInputType == Enum.UserInputType.MouseMovement or p33.UserInputType == Enum.UserInputType.Touch then
            u14 = p33;
        end;
    end);
end;

function u1.DereferenceGuis(p34) -- Line: 292
    p34.Gui = nil;
end;

function u1.UpdateTimeLeft(p35) -- Line: 299
    if not p35.Gui then
        return;
    end;

    if p35.Type ~= "Inbox" then
        return;
    end;

    local File = p35.File;
    local success, result = pcall(function() -- Line: 308
        -- upvalues: File (copy)
        return require(game.ReplicatedStorage.InboxKeep).IsKept(File, "Beequip");
    end);

    if success and result then
        p35.Gui.BeequipSlot.EquippedLabel.Visible = false;

        return;
    end;

    local InboxTime = File:GetInboxTime();
    local Beequips = require(game.ReplicatedStorage.Beequips);
    local v36 = require(game.ReplicatedStorage.OsTime)() - InboxTime;
    local INBOX_MAX_DUR = Beequips.INBOX_MAX_DUR;
    local Color3_fromRGB_ret = Color3.fromRGB(229, 6, 10);
    local Color3_fromRGB_ret2 = Color3.fromRGB(255, 217, 184);
    local v37 = v36 / INBOX_MAX_DUR;
    local v38 = Color3_fromRGB_ret2:Lerp(Color3_fromRGB_ret, (math.clamp(v37 * v37, 0, 1)));
    local TimeString = require(game.ReplicatedStorage.TimeString);
    local EquippedLabel = p35.Gui.BeequipSlot.EquippedLabel;
    EquippedLabel.TextColor3 = v38;
    EquippedLabel.Text = "Time Left: " .. TimeString(INBOX_MAX_DUR - v36, true);
    EquippedLabel.Visible = true;
end;

function u1.FetchGuiObject(u39, p40) -- Line: 350
    -- upvalues: u2 (copy), makeIconDraggable (copy)
    u39.MenuManager = p40;

    if u39.Gui ~= nil then
        return u39.Gui;
    end;

    local u41 = u2:Clone();
    u39.Gui = u41;
    u39.GuiWasAlive = false;
    u41.Position = u39.Position;
    local u42 = false;
    local BeequipSlot = u41.BeequipSlot;
    local BeequipIcon = BeequipSlot.BeequipIcon;
    local Size = BeequipIcon.Size;
    local u43 = nil;

    local function startDrag() -- Line: 398
        -- upvalues: u39 (copy), u42 (ref), BeequipIcon (copy), BeequipSlot (copy), u43 (ref)
        if not u39.Gui then
            print("NOT self.Gui: " .. tostring(u39.Gui));

            return;
        end;

        u42 = true;
        BeequipIcon.Parent = BeequipSlot;
        BeequipIcon.Size = UDim2.new(0, 90, 0, 90);
        BeequipIcon.Position = UDim2.new(0.5, 0, 0.5, 0);
        BeequipIcon.ImageTransparency = 0.6;
        local CursorLayer = require(game.ReplicatedStorage.Menus).GetCursorLayer();
        local v44 = BeequipIcon.AbsolutePosition - CursorLayer.AbsolutePosition;
        BeequipIcon.Parent = CursorLayer;
        BeequipIcon.Position = UDim2.new(0, v44.X + BeequipIcon.Size.X.Offset * 0.5, 0, v44.Y + BeequipIcon.Size.Y.Offset * 0.5);
        u43 = u39:IsCaseRow() and require(game.ReplicatedStorage.HoneycombTools).BuildBeequipEquipEditor(u39.File);

        if u43 then
            u43.DragStart();
            u43.DragUpdate();
            task.spawn(function() -- Line: 441
                -- upvalues: u42 (ref), u43 (ref)
                task.wait();

                while u42 and (u43 ~= nil and u43.Active) do
                    u43.DragUpdate();
                    task.wait(0.06666666666666667);
                end;
            end);
        end;
    end;

    local function stopDrag(p45) -- Line: 458
        -- upvalues: u42 (ref), BeequipIcon (copy), BeequipSlot (copy), Size (copy), u43 (ref), u41 (copy), u39 (copy)
        if not u42 then
            return;
        end;

        u42 = false;
        BeequipIcon.Parent = BeequipSlot;
        BeequipIcon.Size = Size;
        BeequipIcon.Position = UDim2.new(0.5, 0, 0.5, 0);
        BeequipIcon.ImageTransparency = 0;

        if u43 then
            u43.DragUpdate();
            require(game.ReplicatedStorage.Events);
            local _, _ = u43.DragEnd();
        end;

        local EquippedLabel = u41.BeequipSlot.EquippedLabel;
        EquippedLabel.Parent = u41.BeequipSlot.BeequipIcon;
        EquippedLabel.Parent = u41.BeequipSlot;
        u39:UpdateAppearance();

        if p45 and u39.RowSet then
            u39.RowSet:ShiftRow(u39, p45);
        end;
    end;

    BeequipIcon.Draggable = false;
    makeIconDraggable(BeequipIcon, startDrag, stopDrag, u39);
    u39:UpdateAppearance();

    return u41;
end;

function u1.SetFile(p46, p47, p48) -- Line: 515
    if p46.File == p47 then
        return;
    end;

    p46.File = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(p47);
    p46.CachedMods = p47:GenerateModifiers();

    if not p48 then
        p46:UpdateAppearance();
    end;
end;

function u1.UpdateAppearance(p49) -- Line: 545
    if not p49.Gui then
        return;
    end;

    local File = p49.File;
    local Gui = p49.Gui;

    if not Gui.Parent then
        return;
    end;

    if not File then
        Gui.TypeName.Text = "error";
        Gui.Description.Text = "nil";

        return;
    end;

    local TypeDef = File:GetTypeDef();

    if not TypeDef then
        warn("Invalid beequip ", File.Type);

        return;
    end;

    Gui.TypeName.Text = TypeDef.DisplayName;
    Gui.Description.Text = TypeDef.Description;
    Gui.BeequipSlot.Image = TypeDef.Icon;

    if Gui.BeequipSlot.BeequipIcon then
        Gui.BeequipSlot.BeequipIcon.Image = TypeDef.Icon;
    end;

    if p49.Type == "Case" and File:ClientIsEquipped() then
        Gui.BeequipSlot.EquippedLabel.Text = "Equipped";
        Gui.BeequipSlot.EquippedLabel.Visible = true;
    else
        Gui.BeequipSlot.EquippedLabel.Visible = false;
    end;

    p49:UpdateTimeLeft();
end;

function u1.SetPosition(p50, p51, p52) -- Line: 593
    p50.Position = p51;
    local Gui = p50.Gui;

    if not Gui then
        return;
    end;

    if not (p52 or Gui:IsDescendantOf(game)) and true or p52 then
        Gui.Position = p51;

        return;
    end;

    Gui:TweenPosition(p51, "Out", "Elastic", 0.7, true);
end;

function u1.GetSize(p53) -- Line: 616
    if p53.Gui then
        return p53.Gui.Size;
    end;

    return script.BeequipRow.Size;
end;

function u1.Destroy(p54) -- Line: 624
    if not p54.Active then
        return;
    end;

    p54.Active = nil;

    if p54.Gui then
        p54.Gui:Destroy();
        p54.Gui = nil;
    end;

    p54.File = nil;
    p54.CachedMods = nil;
end;

return u1;