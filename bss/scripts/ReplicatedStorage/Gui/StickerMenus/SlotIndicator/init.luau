-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new() -- Line: 4
    -- upvalues: u1 (copy)
    local u2 = {
        Obj = nil,
        Slot = nil,
        Sticker = nil,
        Grids = {}
    };
    local u3 = script.SlotIndicator:Clone();
    u3.Name = "StickerSlotIndicator";
    u3.Visible = true;
    u3.ImageTransparency = 0;
    u3.ImageColor3 = Color3.fromRGB(217, 205, 67);
    u2.Obj = u3;
    setmetatable(u2, u1);
    local RunService = game:GetService("RunService");
    local Color3_fromRGB_ret = Color3.fromRGB(217, 205, 67);
    local Color3_fromRGB_ret2 = Color3.fromRGB(243, 243, 243);
    local u4 = 0;
    u2.AnimConnect = RunService.RenderStepped:Connect(function(p5) -- Line: 30
        -- upvalues: u4 (ref), u3 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
        u4 = u4 + p5 * 6;
        u3.ImageColor3 = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, (math.sin(u4) + 1) * 0.5);
    end);
    u3.Destroying:Connect(function() -- Line: 41
        -- upvalues: u2 (copy)
        u2:Destroy();
    end);

    return u2;
end;

function u1.AddGrid(u6, u7) -- Line: 51
    if not u6.Obj then
        return;
    end;

    if not u7 then
        return;
    end;

    table.insert(u6.Grids, u7);
    u7:DoOnDestroy(function() -- Line: 55
        -- upvalues: u6 (copy), u7 (copy)
        if not u6.Grids then
            return;
        end;

        local v8 = nil;

        for i, v in ipairs(u6.Grids) do
            if u7 == v then
                v8 = i;
                break;
            end;
        end;

        if v8 then
            table.remove(u6.Grids, v8);
        end;
    end);
end;

function u1.SetSlot(p9, p10) -- Line: 70
    if not p9.Obj then
        return;
    end;

    if p9.Slot == p10 then
        return;
    end;

    p9.Slot = p10;

    if not p10 then
        p9:Hide();

        return;
    end;

    local _ = p10.Grid;
    p9.Obj.Position = UDim2.new(0, 0, 0, 0);
    p9.Obj.Parent = p10.Backstage;
end;

function u1.Show(p11) -- Line: 91
    if not p11.Obj then
        return;
    end;

    local Slot = p11.Slot;

    if not Slot then
        return;
    end;

    p11.Obj.Position = UDim2.new(0, 0, 0, 0);
    p11.Obj.Size = UDim2.new(1, 0, 1, 0);
    p11.Obj.Parent = Slot.Backstage;
end;

function u1.Hide(p12) -- Line: 107
    if not p12.Obj then
        return;
    end;

    p12.Obj.Parent = game.ReplicatedStorage;
end;

function u1.Destroy(p13) -- Line: 117
    if not p13.Obj then
        return;
    end;

    p13.Obj = nil;

    if p13.AnimConnect then
        p13.AnimConnect:Disconnect();
        p13.AnimConnect = nil;
    end;

    if p13.OnDestroys then
        for _, v in pairs(p13.OnDestroys) do
            v();
        end;
    end;
end;

function u1.SetSticker(p14, p15) -- Line: 135
    if not p14.Obj then
        return;
    end;

    p14.Sticker = p15;
    local IDString = p15:GetIDString();
    local v16 = nil;

    for _, v in ipairs(p14.Grids) do
        v16 = v._StickerToTile[IDString];

        if v16 then
            break;
        end;
    end;

    if not v16 then
        return;
    end;

    p14:SetSlot(v16.Slot);
end;

function u1.DoOnDestroy(p17, p18) -- Line: 156
    if p17.OnDestroys then
        table.insert(p17.OnDestroys, p18);

        return;
    end;

    p17.OnDestroys = { p18 };
end;

return u1;