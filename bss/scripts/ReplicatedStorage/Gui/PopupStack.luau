-- Decompiled with Potassium's decompiler.

local v1 = {};
local Elastic = Enum.EasingStyle.Elastic;
local Quad = Enum.EasingStyle.Quad;
local u2 = nil;
local u3 = 1;
local u4 = {};
local u5 = {};
local u6 = {};

local function px(p7) -- Line: 95
    -- upvalues: u3 (ref)
    return math.floor(p7 * u3 + 0.5);
end;

local function heightOf(p8) -- Line: 98
    -- upvalues: u2 (ref)
    if p8.Stackable then
        return p8.Obj.Size.Y.Offset;
    end;

    return u2.AbsoluteSize.Y;
end;

local function room() -- Line: 107
    -- upvalues: u2 (ref), u3 (ref)
    local Y = u2.AbsoluteSize.Y;
    local Y2 = u2.AbsolutePosition.Y;
    local v9 = u2:FindFirstAncestorWhichIsA("LayerCollector");

    if not v9 then
        return Y, 0;
    end;

    local v10;

    if game:GetService("UserInputService").TouchEnabled then
        v10 = Y;
    else
        v10 = v9.AbsolutePosition.Y + v9.AbsoluteSize.Y - math.floor(10 * u3 + 0.5) - Y2;
    end;

    local Alerts = v9:FindFirstChild("Alerts");

    if Alerts and Alerts:IsA("GuiObject") then
        local v11 = Alerts.AbsolutePosition.Y - math.floor(6 * u3 + 0.5) - Y2;
        v10 = math.min(v10, v11);
    end;

    local math_max_ret = math.max(v10, Y);
    local v12 = Y2 - (v9.AbsolutePosition.Y + math.floor(85 * u3 + 0.5));

    return math_max_ret, math.max(0, v12);
end;

local function shownPosition(p13) -- Line: 142
    if p13.Stackable then
        return UDim2.new(1, 0, 0, p13.Y);
    end;

    return UDim2.new(0, 0, 0, p13.Y);
end;

local function hiddenPosition(p14) -- Line: 150
    -- upvalues: u3 (ref)
    if not p14.Stackable then
        return UDim2.new(1, 0, 0, p14.Y);
    end;

    local v15;

    if p14.Stackable then
        v15 = UDim2.new(1, 0, 0, p14.Y);
    else
        v15 = UDim2.new(0, 0, 0, p14.Y);
    end;

    return UDim2.new(1, p14.Obj.Size.X.Offset + math.floor(10 * u3 + 0.5), 0, v15.Y.Offset);
end;

local function slide(u16, u17, u18, u19) -- Line: 160
    pcall(function() -- Line: 161
        -- upvalues: u16 (copy), u17 (copy), u18 (copy), u19 (copy)
        u16:TweenPosition(u17, Enum.EasingDirection.Out, u18, u19, true);
    end);
end;

local u20 = nil;

local function rowHeights() -- Line: 174
    -- upvalues: u6 (copy)
    local v21 = 0;
    local v22 = 0;

    for _, v in ipairs(u6) do
        if not v.Closing then
            local Y = v.Obj.AbsoluteSize.Y;

            if v.Mini then
                v21 = math.max(v21, Y);
            else
                v22 = math.max(v22, Y);
            end;
        end;
    end;

    return v22, v21;
end;

local function boxRowHeight() -- Line: 190
    -- upvalues: rowHeights (copy), u3 (ref)
    local v23, v24 = rowHeights();

    if v23 > 0 and v24 > 0 then
        return v23 + math.floor(6 * u3 + 0.5) + v24;
    end;

    return v23 + v24;
end;

local function arrangeUpward(p25) -- Line: 207
    -- upvalues: u3 (ref), room (copy), u2 (ref), rowHeights (copy), u5 (copy), Elastic (copy)
    local math_floor_ret = math.floor(6 * u3 + 0.5);
    local _, v26 = room();
    local Y = u2.AbsoluteSize.Y;
    local v27, v28 = rowHeights();
    local v29;

    if v27 > 0 and v28 > 0 then
        v29 = v27 + math.floor(6 * u3 + 0.5) + v28;
    else
        v29 = v27 + v28;
    end;

    if v29 > 0 then
        Y = Y - v29 - math_floor_ret;
    end;

    local v30 = 0;

    for i, v in ipairs(u5) do
        v30 = v30 + v.Height + (i <= 1 and 0 or math_floor_ret);
    end;

    if p25 then
        v30 = v30 + p25 + (#u5 <= 0 and 0 or math_floor_ret);

        if #u5 > 0 and Y + v26 < v30 then
            return nil;
        end;
    end;

    if Y + v26 < v30 then
        Y = v30 - v26;
    end;

    for _, v in ipairs(u5) do
        local v31 = Y - v.Height;

        if v.Y ~= v31 then
            local v32 = v.Y < v31;
            v.Y = v31;

            if not v.Closing then
                if v32 then
                    local Obj = v.Obj;
                    local u33;

                    if v.Stackable then
                        u33 = UDim2.new(1, 0, 0, v.Y);
                    else
                        u33 = UDim2.new(0, 0, 0, v.Y);
                    end;

                    local u34 = Elastic;
                    local u35 = 0.5;
                    pcall(function() -- Line: 161
                        -- upvalues: Obj (copy), u33 (copy), u34 (copy), u35 (copy)
                        Obj:TweenPosition(u33, Enum.EasingDirection.Out, u34, u35, true);
                    end);
                else
                    local Obj = v.Obj;
                    local u36;

                    if v.Stackable then
                        u36 = UDim2.new(1, 0, 0, v.Y);
                    else
                        u36 = UDim2.new(0, 0, 0, v.Y);
                    end;

                    local Quad2 = Enum.EasingStyle.Quad;
                    local u37 = 0.2;
                    pcall(function() -- Line: 161
                        -- upvalues: Obj (copy), u36 (copy), Quad2 (copy), u37 (copy)
                        Obj:TweenPosition(u36, Enum.EasingDirection.Out, Quad2, u37, true);
                    end);
                end;
            end;
        end;

        Y = v31 - math_floor_ret;
    end;

    if p25 then
        return Y - p25;
    end;

    return nil;
end;

local function arrangeDownward(p38) -- Line: 267
    -- upvalues: u3 (ref), u5 (copy), room (copy)
    local math_floor_ret = math.floor(6 * u3 + 0.5);
    local v39 = 0;

    for i, v in ipairs(u5) do
        v39 = v39 + v.Height + (i <= 1 and 0 or math_floor_ret);
    end;

    if p38 then
        v39 = v39 + p38 + (#u5 <= 0 and 0 or math_floor_ret);
    end;

    local v40, v41 = room();

    if p38 and (#u5 > 0 and v40 + v41 < v39) then
        return nil;
    end;

    local v42 = v40 >= v39 and 0 or math.max(-v41, v40 - v39);

    for _, v in ipairs(u5) do
        if v.Y ~= v42 then
            v.Y = v42;

            if not v.Closing then
                local Obj = v.Obj;
                local u43;

                if v.Stackable then
                    u43 = UDim2.new(1, 0, 0, v.Y);
                else
                    u43 = UDim2.new(0, 0, 0, v.Y);
                end;

                local Quad2 = Enum.EasingStyle.Quad;
                local u44 = 0.2;
                pcall(function() -- Line: 161
                    -- upvalues: Obj (copy), u43 (copy), Quad2 (copy), u44 (copy)
                    Obj:TweenPosition(u43, Enum.EasingDirection.Out, Quad2, u44, true);
                end);
            end;
        end;

        v42 = v42 + v.Height + math_floor_ret;
    end;

    return v42;
end;

local function arrange(p45) -- Line: 303
    -- upvalues: arrangeUpward (copy)
    return arrangeUpward(p45);
end;

local function close(u46) -- Line: 312
    -- upvalues: hiddenPosition (copy), u5 (copy), arrangeUpward (copy), u20 (ref)
    if u46.Closing then
        return;
    end;

    u46.Closing = true;
    local Obj = u46.Obj;
    local u47 = hiddenPosition(u46);
    local Quint = Enum.EasingStyle.Quint;
    local u48 = 0.2;
    pcall(function() -- Line: 161
        -- upvalues: Obj (copy), u47 (copy), Quint (copy), u48 (copy)
        Obj:TweenPosition(u47, Enum.EasingDirection.Out, Quint, u48, true);
    end);
    task.delay(0.2, function() -- Line: 320
        -- upvalues: Obj (copy), u5 (ref), u46 (copy), arrangeUpward (ref), u20 (ref)
        pcall(function() -- Line: 321
            -- upvalues: Obj (ref)
            Obj:Destroy();
        end);
        local table_find_ret = table.find(u5, u46);

        if table_find_ret then
            table.remove(u5, table_find_ret);
        end;

        arrangeUpward(nil);
        u20();
    end);
end;

local function show(u49, p50) -- Line: 335
    -- upvalues: u2 (ref), u5 (copy), hiddenPosition (copy), close (copy)
    local Obj = u49.Obj;
    u49.Y = p50;
    local v51;

    if u49.Stackable then
        v51 = u49.Obj.Size.Y.Offset;
    else
        v51 = u2.AbsoluteSize.Y;
    end;

    u49.Height = v51;
    table.insert(u5, u49);

    if u49.Stackable then
        Obj.AnchorPoint = Vector2.new(1, 0);
    end;

    Obj.Position = hiddenPosition(u49);
    Obj.Parent = u2;
    local u52;

    if u49.Stackable then
        u52 = UDim2.new(1, 0, 0, u49.Y);
    else
        u52 = UDim2.new(0, 0, 0, u49.Y);
    end;

    local Quad2 = Enum.EasingStyle.Quad;
    local u53 = 0.2;
    pcall(function() -- Line: 161
        -- upvalues: Obj (copy), u52 (copy), Quad2 (copy), u53 (copy)
        Obj:TweenPosition(u52, Enum.EasingDirection.Out, Quad2, u53, true);
    end);
    task.delay(0.2 + u49.Dur, function() -- Line: 352
        -- upvalues: close (ref), u49 (copy)
        close(u49);
    end);
end;

u20 = function() -- Line: 359
    -- upvalues: u2 (ref), u4 (copy), u5 (copy), arrangeUpward (copy), show (copy)
    if not u2 then
        return;
    end;

    while #u4 > 0 do
        for _, v in ipairs(u5) do
            if v.Closing then
                return;
            end;
        end;

        local v54 = u4[1];
        local v55;

        if #u5 > 0 then
            if not (v54.Stackable and u5[#u5].Stackable) then
                return;
            end;

            if #u5 >= 4 then
                return;
            end;

            local v56;

            if v54.Stackable then
                v56 = v54.Obj.Size.Y.Offset;
            else
                v56 = u2.AbsoluteSize.Y;
            end;

            v55 = arrangeUpward(v56);

            if not v55 then
                return;
            end;
        else
            local v57;

            if v54.Stackable then
                v57 = v54.Obj.Size.Y.Offset;
            else
                v57 = u2.AbsoluteSize.Y;
            end;

            v55 = arrangeUpward(v57) or 0;
        end;

        table.remove(u4, 1);
        show(v54, v55);
    end;
end;

local function boxPosition(p58, p59, p60) -- Line: 406
    local Parent = p58.Parent;
    local AbsolutePosition = Parent.AbsolutePosition;
    local AbsoluteSize = Parent.AbsoluteSize;
    local Position = p58.Position;
    local AbsoluteSize2 = p58.AbsoluteSize;
    local AnchorPoint = p58.AnchorPoint;

    return UDim2.new(Position.X.Scale, math.floor(p59 - AbsolutePosition.X - Position.X.Scale * AbsoluteSize.X + AnchorPoint.X * AbsoluteSize2.X + 0.5), Position.Y.Scale, (math.floor(p60 - AbsolutePosition.Y - Position.Y.Scale * AbsoluteSize.Y + AnchorPoint.Y * AbsoluteSize2.Y + 0.5)));
end;

local function boxLines() -- Line: 418
    -- upvalues: u2 (ref)
    local AbsolutePosition = u2.AbsolutePosition;
    local AbsoluteSize = u2.AbsoluteSize;

    return AbsolutePosition.X + AbsoluteSize.X, AbsolutePosition.Y + AbsoluteSize.Y;
end;

local function slideBox(u61, u62, u63) -- Line: 424
    -- upvalues: boxPosition (copy), Quad (copy)
    local Obj = u61.Obj;
    u61.Move = (u61.Move or 0) + 1;
    local Move = u61.Move;
    pcall(function() -- Line: 430
        -- upvalues: Obj (copy), boxPosition (ref), u62 (copy), u63 (copy), Quad (ref)
        Obj:TweenPosition(boxPosition(Obj, u62, u63), Enum.EasingDirection.Out, Quad, 0.25, true);
    end);
    task.delay(0.3, function() -- Line: 436
        -- upvalues: u61 (copy), Move (copy), u62 (copy), u63 (copy), Obj (copy)
        if u61.Move ~= Move then
            return;
        end;

        pcall(function() -- Line: 438
            -- upvalues: u62 (ref), u63 (ref), Obj (ref)
            local v64 = Vector2.new(u62, u63) - Obj.AbsolutePosition;

            if v64.Magnitude > 1 then
                Obj.Position = Obj.Position + UDim2.new(0, v64.X, 0, v64.Y);
            end;
        end);
    end);
end;

local function arrangeBoxes() -- Line: 452
    -- upvalues: u2 (ref), rowHeights (copy), u3 (ref), u6 (copy), boxPosition (copy), slideBox (copy)
    local AbsolutePosition = u2.AbsolutePosition;
    local AbsoluteSize = u2.AbsoluteSize;
    local v65 = AbsolutePosition.X + AbsoluteSize.X;
    local v66 = AbsolutePosition.Y + AbsoluteSize.Y;
    local v67 = rowHeights();
    local v68;

    if v67 > 0 then
        v68 = v66 - v67 - math.floor(6 * u3 + 0.5);
    else
        v68 = v66;
    end;

    local v69 = v65;
    local u70 = v69;
    local v71 = v69;
    v69 = u70;
    v71 = u70;

    for _, v in ipairs(u6) do
        if not v.Closing then
            local Obj = v.Obj;
            local AbsoluteSize2 = Obj.AbsoluteSize;
            local v72;

            if v.Mini then
                v72 = v65;
            else
                v72 = v69;
            end;

            local v73;

            if v.Mini then
                v73 = v68;
            else
                v73 = v66;
            end;

            local v74 = v72 - AbsoluteSize2.X;
            local u75 = v73 - AbsoluteSize2.Y;

            if v.X ~= v74 or v.Y ~= u75 then
                if v.New then
                    v.New = nil;
                    pcall(function() -- Line: 477
                        -- upvalues: Obj (copy), boxPosition (ref), u70 (copy), AbsoluteSize2 (copy), u75 (copy)
                        Obj.Position = boxPosition(Obj, u70 + AbsoluteSize2.X * 0.25, u75);
                    end);
                end;

                v.X = v74;
                v.Y = u75;
                slideBox(v, v74, u75);
            end;

            if v.Mini then
                v65 = v74 - math.floor(0 * u3 + 0.5);
            else
                v69 = v74 - math.floor(0 * u3 + 0.5);
            end;
        end;
    end;
end;

local function findBox(p76) -- Line: 496
    -- upvalues: u6 (copy)
    for i, v in ipairs(u6) do
        if v.Obj == p76 then
            return v, i;
        end;
    end;

    return nil;
end;

function v1.ShowBox(p77, p78) -- Line: 513
    -- upvalues: u2 (ref), u6 (copy), arrangeBoxes (copy), arrangeUpward (copy)
    if not u2 then
        return false;
    end;

    if typeof(p77) ~= "Instance" or not (p77:IsA("GuiObject") and (p77.Parent and p77.Parent:IsA("GuiBase2d"))) then
        return false;
    end;

    local v79 = nil;

    for _, v in ipairs(u6) do
        if v.Obj == p77 then
            v79 = v;
            break;
        end;
    end;

    if v79 then
        if v79.Closing then
            v79.Closing = nil;
            v79.X = nil;
            v79.Y = nil;
        end;
    else
        local v80 = {
            New = true,
            Obj = p77
        };

        if type(p78) == "table" then
            v80.Mini = p78.Mini == true;
            v80.Leftmost = p78.Leftmost == true;
        end;

        local v81 = #u6 + 1;

        if not v80.Leftmost then
            for i, v in ipairs(u6) do
                if v.Leftmost then
                    v81 = i;
                    break;
                end;
            end;
        end;

        table.insert(u6, v81, v80);
    end;

    p77.Visible = true;
    arrangeBoxes();
    arrangeUpward(nil);

    return true;
end;

function v1.HideBox(u82, u83) -- Line: 558
    -- upvalues: u2 (ref), u6 (copy), boxPosition (copy), Quad (copy), arrangeBoxes (copy), arrangeUpward (copy), u20 (ref)
    if not u2 then
        return false;
    end;

    local u84 = nil;

    for _, v in ipairs(u6) do
        if v.Obj == u82 then
            u84 = v;
            break;
        end;
    end;

    if not u84 then
        return false;
    end;

    if u84.Closing then
        return true;
    end;

    u84.Closing = true;
    u84.Move = (u84.Move or 0) + 1;
    local Move = u84.Move;
    local AbsolutePosition = u2.AbsolutePosition;
    local AbsoluteSize = u2.AbsoluteSize;
    local u85 = AbsolutePosition.X + AbsoluteSize.X;
    local _ = AbsolutePosition.Y + AbsoluteSize.Y;
    pcall(function() -- Line: 572
        -- upvalues: u84 (copy), u82 (copy), boxPosition (ref), u85 (copy), Quad (ref)
        local v86;

        if u84.Y then
            v86 = u84.Y;
        else
            v86 = u82.AbsolutePosition.Y;
        end;

        u82:TweenPosition(boxPosition(u82, u85 + u82.AbsoluteSize.X * 0.25, v86), Enum.EasingDirection.Out, Quad, 0.25, true);
    end);
    task.delay(0.25, function() -- Line: 577
        -- upvalues: u84 (copy), Move (copy), u82 (copy), u6 (ref), u83 (copy)
        if u84.Move ~= Move or not u84.Closing then
            return;
        end;

        pcall(function() -- Line: 579
            -- upvalues: u82 (ref)
            u82.Visible = false;
        end);
        local v87 = u82;
        local v88 = nil;

        for i, v in ipairs(u6) do
            if v.Obj == v87 then
                v88 = i;
                break;
            end;
        end;

        if v88 then
            table.remove(u6, v88);
        end;

        if u83 then
            pcall(u83);
        end;
    end);
    arrangeBoxes();
    arrangeUpward(nil);
    u20();

    return true;
end;

function v1.Push(p89, p90, p91, p92, p93) -- Line: 613
    -- upvalues: u5 (copy), close (copy), u4 (copy), u20 (ref)
    if not p92 then
        require(game.ReplicatedStorage.ScreenInfo).ResizeGui(p89);
    end;

    local v94 = {
        Obj = p89,
        Dur = p90,
        Stackable = p92 == true
    };

    if p91 then
        for _, v in ipairs(table.clone(u5)) do
            close(v);
        end;

        table.insert(u4, 1, v94);
    elseif p93 then
        table.insert(u4, 1, v94);
    else
        table.insert(u4, v94);
    end;

    u20();
end;

function v1.Remove(u95) -- Line: 654
    -- upvalues: u4 (copy), u5 (copy), close (copy)
    for i, v in ipairs(u4) do
        if v.Obj == u95 then
            table.remove(u4, i);
            pcall(function() -- Line: 659
                -- upvalues: u95 (copy)
                u95:Destroy();
            end);

            return true;
        end;
    end;

    for _, v in ipairs(u5) do
        if v.Obj == u95 then
            close(v);

            return true;
        end;
    end;

    return false;
end;

function v1.Init(p96) -- Line: 676
    -- upvalues: u2 (ref), u3 (ref), u20 (ref)
    u2 = p96:WaitForChild("PopupStack");
    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    ScreenInfo.ResizeGui(u2);
    u3 = ScreenInfo.GetTileScale();
    u20();
end;

return v1;