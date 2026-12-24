-- Decompiled with Potassium's decompiler.

local u1 = {};
script.ProtoGrid:Clone();
local u2 = script.ProtoSlot:Clone();
u1.DEFAULT_NUM_SLOTS = 7;
local u14 = {
    FirstOpenSlotIndex = function(p3) -- Line: 19
        for i = 1, p3.NumSlots do
            if p3.Slots[i] == nil then
                return i;
            end;

            local _ = i;
        end;

        return nil;
    end,

    RemoveTileAt = function(p4, p5) -- Line: 34
        local v6 = p4.Slots[p5];
        p4.Slots[p5] = nil;

        if not v6 then
            return;
        end;

        v6.Grid = nil;
        v6:Destroy();
    end,

    RemoveTile = function(p7, p8) -- Line: 50
        local v9 = nil;

        for i = 1, p7.NumSlots do
            if p7.Slots[i] == p8 then
                v9 = i;
                break;
            end;

            local _ = i;
        end;

        if v9 then
            p7:RemoveTileAt(v9);
        end;
    end,

    SlotToPos = function(p10, p11) -- Line: 68
        return UDim2.new(0.5 + p10.StrideX * (p11 - 1), 0, 0.5, 0);
    end,

    SlotToAbsolutePos = function(p12, p13) -- Line: 76
        local AbsolutePosition = p12.Obj.AbsolutePosition;

        if p13 == 1 then
            return AbsolutePosition;
        end;

        return Vector2.new(AbsolutePosition.X + p12.Obj.AbsoluteSize.X * p12.StrideX * (p13 - 1), AbsolutePosition.Y);
    end
};
local u15 = {
    Enum.KeyCode.One,
    Enum.KeyCode.Two,
    Enum.KeyCode.Three,
    Enum.KeyCode.Four,
    Enum.KeyCode.Five,
    Enum.KeyCode.Six,
    Enum.KeyCode.Seven,
    Enum.KeyCode.Eight,
    Enum.KeyCode.Nine,
    Enum.KeyCode.Zero
};
local u16 = { Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1 };

function u14.GetPlayerActiveTile(p17, p18) -- Line: 128
    local PlayerActiveIndex = p17:GetPlayerActiveIndex(p18);

    if PlayerActiveIndex then
        return p17.Slots[PlayerActiveIndex];
    end;

    return nil;
end;

function u14.GetPlayerActiveIndex(p19, p20) -- Line: 140
    for i = 1, p19.NumSlots do
        local v21 = p19.Slots[i];

        if v21 and v21.PA == p20 then
            return i;
        end;

        local _ = i;
    end;

    return nil;
end;

function u14.AddTile(p22, p23, p24) -- Line: 159
    -- upvalues: u16 (copy), u15 (copy)
    local v25 = p24 or p22:FirstOpenSlotIndex();

    if not v25 then
        return false;
    end;

    p22:RemoveTileAt(v25);
    p22.Slots[v25] = p23;
    p23.Grid = p22;

    if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
        if v25 <= #u16 then
            p23:InitToGamepadHotkey(u16[v25]);
        end;
    else
        p23:InitToHotkey(u15[v25]);
    end;

    p23.Obj.Parent = p22.SlotObjs[v25];
    p23:Pop();
    local Border = p23.Obj:FindFirstChild("Border");

    if Border then
        Border.Selectable = true;
        require(game.ReplicatedStorage.Gui.GamepadUtil).AddYMenuSelectable(Border);
    end;

    return true;
end;

function u14.GetWidth(p26) -- Line: 228
    return p26.Obj.Size.X.Offset * p26.StrideX * p26.NumSlots;
end;

function u14.GetHeight(p27) -- Line: 234
    return p27.Obj.Size.Y.Offset;
end;

function u14.GetPos(p28) -- Line: 240
    return p28.Obj.Position;
end;

function u14.AddToScreen(p29, p30) -- Line: 248
    p29.Obj.Parent = p30;
    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    ScreenInfo.ResizeGui(p29.Obj);
    local TileScale = ScreenInfo.GetTileScale();
    local v31 = 0;

    if TileScale < 0.99 then
        v31 = v31 + 4 * TileScale;
    end;

    p29.PosClosed = UDim2.new(1, 0, 1, p29.Obj.Size.Y.Offset * -2);
    p29.PosOpened = UDim2.new(0.5, p29:GetWidth() * -0.5, 1, p29.Obj.Size.Y.Offset * -1 - v31);
    local v32;

    if p29.Opened then
        v32 = p29.PosOpened;
    else
        v32 = p29.PosClosed;
    end;

    p29.Obj.Position = v32;
end;

function u14.AddPlayerActive(p33, p34, p35) -- Line: 282
    if typeof(p34) == "string" then
        p34 = require(game.ReplicatedStorage.PlayerActives).Get(p34);

        if not p34 then
            return nil;
        end;
    end;

    local PlayerActiveIndex = p33:GetPlayerActiveIndex(p34);

    if PlayerActiveIndex then
        p33:RemoveTileAt(PlayerActiveIndex);

        if PlayerActiveIndex == p35 then
            return nil;
        end;
    end;

    local v36 = require(script.Parent.PAGuiTiles).new(p34);

    if not v36 then
        return nil;
    end;

    p33:AddTile(v36, p35);

    return v36;
end;

function u14.ClientSave(p37) -- Line: 324
    local function resolvePAName(p38) -- Line: 328
        return not p38 and "nil" or (not p38.PA and "nil" or p38.PA.Name);
    end;

    local v39 = {};

    for i = 1, p37.NumSlots do
        local v40 = p37.Slots[i];
        v39[i] = not v40 and "nil" or (not v40.PA and "nil" or v40.PA.Name);
        local _ = i;
    end;

    require(game.ReplicatedStorage.Events).ClientCall("PlayerQuickbarEvent", v39);
end;

function u14.ClientLoad(p41) -- Line: 344
    p41:DestroyTiles();
    local v42 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v42.Settings then
        v42.Settings = {};
    end;

    local v43 = v42.Settings.PlayerActivesBar or { "nil", "nil", "nil", "nil", "nil" };

    for i = 1, p41.NumSlots do
        local v44 = v43[i] or "nil";
        local v45;

        if v44 == "nil" then
            v45 = i;
        else
            p41:AddPlayerActive(v44, i);
            v45 = i;
        end;
    end;

    for i = 1, p41.NumSlots do
        local v46 = p41.Slots[i];
        local v47;

        if v46 then
            v46:ClientLoad();
            v47 = i;
        else
            v47 = i;
        end;
    end;
end;

function u14.DestroyTiles(p48) -- Line: 377
    for i = 1, p48.NumSlots do
        p48:RemoveTileAt(i);
        local _ = i;
    end;
end;

function u14.Hide(p49) -- Line: 386
    p49.Obj.Visible = false;

    if p49.HidableDescendents then
        for _, v in ipairs(p49.HidableDescendents) do
            v.Visible = false;
        end;
    end;
end;

function u14.Reveal(p50) -- Line: 396
    p50.Obj.Visible = true;

    if p50.HidableDescendents then
        for _, v in ipairs(p50.HidableDescendents) do
            v.Visible = true;
        end;
    end;
end;

function u14.ColorSlots(p51, p52, p53) -- Line: 409
    if not p52 then
        p52 = Color3.fromRGB(255, 255, 255);
        p53 = 0.5;
    end;

    for i = 1, p51.NumSlots do
        local v54 = p51.SlotObjs[i];
        v54.ImageColor3 = p52;
        v54.ImageTransparency = p53;
        local _ = i;
    end;
end;

function u14.Highlight(p55) -- Line: 426
    if p55.Highlighted then
        return;
    end;

    p55.Highlighted = true;
    p55:ColorSlots(Color3.fromRGB(60, 255, 60), 0);

    for i = 1, p55.NumSlots do
        local v56 = p55.Slots[i];

        if v56 then
            v56:UpdateColor();
        end;

        p55.SlotObjs[i]:TweenSize(UDim2.new(1.12, 0, 1.12, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.1, true);
        local _ = i;
    end;
end;

function u14.Unhighlight(p57) -- Line: 456
    if not p57.Highlighted then
        return;
    end;

    p57.Highlighted = false;
    p57:ColorSlots();

    for i = 1, p57.NumSlots do
        local v58 = p57.Slots[i];

        if v58 then
            v58:UpdateColor();
        end;

        p57.SlotObjs[i]:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.1, true);
        local _ = i;
    end;
end;

function u14.GetBoundingBox(p59) -- Line: 481
    local AbsoluteSize = p59.Obj.AbsoluteSize;
    local X = AbsoluteSize.X;
    local _ = p59.Obj.AnchorPoint;
    local AbsolutePosition = p59.Obj.AbsolutePosition;
    local X2 = AbsolutePosition.X;
    local Y = AbsolutePosition.Y;

    return X2, Y, X2 + X * p59.StrideX * (p59.NumSlots - 1) + X, Y + AbsoluteSize.Y;
end;

function u14.CheckDepositSlot(p60, p61, p62, p63) -- Line: 513
    local AbsoluteSize = p60.Obj.AbsoluteSize;
    local X = AbsoluteSize.X;
    local Y = AbsoluteSize.Y;
    local _ = p60.Obj.AnchorPoint;
    local v64 = p60:SlotToAbsolutePos(1);
    local X2 = v64.X;
    local Y2 = v64.Y;

    if p63 < Y2 then
        return nil;
    end;

    if Y2 + Y < p63 then
        return nil;
    end;

    if p62 < X2 then
        return nil;
    end;

    local v65 = X * p60.StrideX;

    if X2 + v65 * (p60.NumSlots - 1) + X < p62 then
        return nil;
    end;

    for i = 1, p60.NumSlots do
        if p62 - X2 < X then
            return i;
        end;

        X2 = X2 + v65;
        local _ = i;
    end;

    return nil;
end;

local u66 = nil;

function u1.new(p67) -- Line: 591
    -- upvalues: u1 (copy), u14 (copy), u2 (copy), u66 (ref)
    local v68 = {
        Alive = true,
        Opened = true,
        Highlighted = false,
        Name = p67.Name or "ActivesQuickbar",
        NumSlots = p67.NumSlots or u1.DEFAULT_NUM_SLOTS,
        Slots = {},
        SlotObjs = {},
        PosY = p67.PosY or 0.6,
        StrideX = p67.Stride or 1.1,
        Obj = script.ProtoGrid:Clone()
    };

    if require(game.ReplicatedStorage.ScreenInfo).CheckIfMobile() then
        v68.Obj.Size = UDim2.new(0, 66, 0, 66);
    end;

    v68.Obj.Name = v68.Name;

    for i, v in pairs(u14) do
        v68[i] = v;
    end;

    for i = 1, v68.NumSlots do
        local v69 = u2:Clone();
        v69.Position = v68:SlotToPos(i);
        v69.Parent = v68.Obj;
        v68.SlotObjs[i] = v69;
        local _ = i;
    end;

    u66 = v68;

    return v68;
end;

function u1.GetActive() -- Line: 654
    -- upvalues: u66 (ref)
    return u66;
end;

return u1;