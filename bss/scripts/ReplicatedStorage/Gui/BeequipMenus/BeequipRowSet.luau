-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new(p2, p3, p4) -- Line: 7
    -- upvalues: u1 (copy)
    local v5 = {
        PlayerStats = nil,
        Gui = nil,
        GuiWasAlive = false,
        Capacity = nil,
        MenuManager = p3,
        Type = p4,
        GuiSize = UDim2.new(0, 0, 0, 0),
        BeequipFetcher = p2,
        Rows = {}
    };
    setmetatable(v5, u1);

    return v5;
end;

function u1.DereferenceGuis(p6) -- Line: 38
    p6.Gui = nil;

    for _, v in ipairs(p6.Rows) do
        v:DereferenceGuis();
    end;
end;

function u1.FetchGuiObject(p7) -- Line: 48
    if p7.Gui ~= nil then
        return p7.Gui;
    end;

    local Frame = Instance.new("Frame");
    p7.Gui = Frame;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.new(0, 1, 0, 1);

    for _, v in ipairs(p7.Rows) do
        v:FetchGuiObject(p7.MenuManager).Parent = Frame;
    end;

    return Frame;
end;

function u1.AssignCaseFetcher(p8) -- Line: 97
    function p8.BeequipFetcher() -- Line: 101
        local v9 = {};
        local v10 = require(game.ReplicatedStorage.ClientStatCache):Get();

        if not v10 then
            return v9, 5;
        end;

        local Case = v10.Beequips.Case;
        local BeequipCaseEntry = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);

        for _, v in ipairs(Case) do
            local v11 = BeequipCaseEntry.FromData(v):FetchBeequip(v10, false);

            if v11 then
                table.insert(v9, v11);
            end;
        end;

        return v9, v10.Beequips.CaseSize or 5;
    end;

    return p8.BeequipFetcher;
end;

function u1.AssignStorageFetcher(p12) -- Line: 139
    function p12.BeequipFetcher() -- Line: 143
        local v13 = {};
        local v14 = require(game.ReplicatedStorage.ClientStatCache):Get();

        if not v14 then
            return v13, 10;
        end;

        local Storage = v14.Beequips.Storage;
        local BeequipFile = require(game.ReplicatedStorage.Beequips.BeequipFile);

        for _, v in ipairs(Storage) do
            table.insert(v13, BeequipFile.FromData(v));
        end;

        return v13, v14.Beequips.StorageSize or 10;
    end;

    return p12.BeequipFetcher;
end;

function u1.AssignInboxFetcher(p15) -- Line: 182
    function p15.BeequipFetcher() -- Line: 184
        local v16 = {};
        local v17 = require(game.ReplicatedStorage.ClientStatCache):Get();
        local Beequips = require(game.ReplicatedStorage.Beequips);

        if not v17 then
            return v16, Beequips.INBOX_CAPACITY;
        end;

        local Inbox = v17.Beequips.Inbox;
        local BeequipFile = require(game.ReplicatedStorage.Beequips.BeequipFile);

        for _, v in ipairs(Inbox) do
            table.insert(v16, BeequipFile.FromData(v));
        end;

        return v16, Beequips.INBOX_CAPACITY;
    end;

    return p15.BeequipFetcher;
end;

function u1.AssignPermanentsFetcher(p18) -- Line: 213
    function p18.BeequipFetcher() -- Line: 216
        local v19 = {};
        local v20 = require(game.ReplicatedStorage.ClientStatCache):Get();
        local Beequips = require(game.ReplicatedStorage.Beequips);

        if not v20 then
            return v19, Beequips.PERMANENT_CAPACITY;
        end;

        local Permanents = v20.Beequips.Permanents;
        local BeequipFile = require(game.ReplicatedStorage.Beequips.BeequipFile);

        for _, v in ipairs(Permanents) do
            table.insert(v19, BeequipFile.FromData(v));
        end;

        return v19, Beequips.PERMANENT_CAPACITY;
    end;

    return p18.BeequipFetcher;
end;

function u1.Update(p21) -- Line: 245
    local v22, v23 = p21.BeequipFetcher();
    p21.Capacity = v23;
    p21:UpdateFromList(v22);
end;

function u1.GetBeequipInfo(p24) -- Line: 257
    return p24.BeequipFetcher();
end;

function u1.UpdateFromList(p25, p26, p27) -- Line: 265
    require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipRow);
    local v28 = {};
    local v29 = {};

    for _, v in ipairs(p26) do
        local v30 = v;

        for _, v2 in ipairs(p25.Rows) do
            if v30:Equals(v2.File) then
                v2:SetFile(v30, true);
                v28[v30] = v2;
                v29[v2] = v30;
            end;
        end;
    end;

    local BeequipRow = require(script.Parent.BeequipRow);
    local v31 = {};

    for _, v in ipairs(p26) do
        local v32 = v28[v];

        if not v32 then
            v32 = BeequipRow.new(v, p25.Type, p25);

            if p25.Gui then
                v32:FetchGuiObject().Parent = p25.Gui;
            end;
        end;

        table.insert(v31, v32);
    end;

    for _, v in ipairs(p25.Rows) do
        if not v29[v] then
            v:Destroy();
        end;
    end;

    p25.Rows = v31;
    p25:ArrangeRows(p27);
end;

function u1.ShiftRow(p33, p34, p35, p36) -- Line: 331
    local v37 = nil;

    for i, v in ipairs(p33.Rows) do
        if v == p34 then
            v37 = i;
            break;
        end;
    end;

    if not v37 then
        print("could not find row");

        return;
    end;

    local math_clamp_ret = math.clamp(v37 + p35, 1, #p33.Rows);

    if math_clamp_ret == v37 then
        return;
    end;

    table.remove(p33.Rows, v37);
    table.insert(p33.Rows, math_clamp_ret, p34);
    p33:ArrangeRows(p36);
    local v38 = {};

    for _, v in ipairs(p33.Rows) do
        local File = v.File;

        if File then
            table.insert(v38, File.IDs);
        end;
    end;

    local v39 = {
        Menu = p33.Type,
        Order = v38
    };
    require(game.ReplicatedStorage.Events).ClientCall("BeequipEvent", "Organize", v39);
end;

function u1.ArrangeRows(p40, p41) -- Line: 394
    local Size = script.Parent.BeequipRow.BeequipRow.Size;
    local _ = Size.Y.Offset;
    local v42 = Size.Y.Offset * 0.125;
    local v43 = 0;

    for _, v in ipairs(p40.Rows) do
        v:SetPosition(UDim2.new(0, 0, 0, v43), p41);
        v:UpdateAppearance();
        v43 = v43 + (v:GetSize().Y.Offset + v42);
    end;

    p40.GuiSize = UDim2.new(Size.X.Offset, Size.X.Scale, 0, v43 - v42);

    if p40.Gui then
        p40.Gui.Size = p40.GuiSize;
    end;
end;

return u1;