-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local GuiGrid = require(game.ReplicatedStorage.Gui.GuiGrid);
setmetatable(u1, GuiGrid);

local function assignButton(p2, u3) -- Line: 14
    local u4 = false;
    p2.MouseButton1Click:Connect(function() -- Line: 16
        -- upvalues: u4 (ref), u3 (copy)
        if u4 then
            return;
        end;

        u4 = true;
        u3();
        task.wait(0.1);
        u4 = false;
    end);
end;

function u1.TradablesToGridParams(p5, p6, p7, p8) -- Line: 27
    local v9 = math.max(#p5, p7 or 1) / p6;
    local math_ceil_ret = math.ceil(v9);
    local v10 = p8 or self.SlotSize;

    return {
        SimpleSlots = true,
        TileSize = Vector2.new(v10, v10),
        Stride = Vector2.new(1.1, 1.1),
        NumCols = p6,
        NumRows = math_ceil_ret
    };
end;

function u1.new(p11, p12, p13, p14, p15, p16, p17) -- Line: 52
    -- upvalues: u1 (copy), GuiGrid (copy)
    local v18 = u1.TradablesToGridParams(p11, p12, p13, p17 or 64);
    local v19 = GuiGrid.new(v18);
    setmetatable(v19, u1);
    v19.MinNumSlots = p13;
    v19.TradableToTile = {};
    v19.IsInventory = p14;
    v19.IsMyOffer = p15;
    v19.TradableGridType = p14 and "Inventory" or (p15 and "MyOffer" or "TheirOffer");

    for i, v in ipairs(p11) do
        v19:AddTradable(v, i);
    end;

    return v19;
end;

function u1.AddTradable(u20, u21, p22) -- Line: 94
    if not p22 and u20:CountOccupiedSlots() >= u20.NumSlots then
        print("should resize");
        u20:ResizeToSlotCount(u20.NumSlots + 1);
    end;

    local u23 = require(game.ReplicatedStorage.Gui.GuiTile).new();
    u23:IsolateImage();
    u23:GrowOnHover();
    u23.Tradable = u21;
    u23:SetImage(u21:GetImage(), 1);
    u20.TradableToTile[u21.IDString] = u23;
    u23:DoOnDestroy(function() -- Line: 130
        -- upvalues: u23 (copy), u20 (copy), u21 (copy)
        if not u23.Tradable then
            return;
        end;

        u23.Tradable = nil;

        if u20.TradableToTile[u21.IDString] == u23 then
            u20.TradableToTile[u21.IDString] = nil;
        end;
    end);
    local u24 = nil;
    local TradeGui = require(game.ReplicatedStorage.Gui.TradeGui);
    u23:OnClick(function() -- Line: 160
        -- upvalues: TradeGui (copy), u23 (copy), u24 (ref)
        local ItemInspector = TradeGui.GetItemInspector();

        if ItemInspector then
            if ItemInspector.Tile == u23 and (require(game.ReplicatedStorage.Gui.GamepadUtil).CursorEnabled() and u24) then
                u24();
            end;

            print("trying to set inspector tile");
            ItemInspector:SetTile(u23);
        end;
    end);

    if u20.TradableGridType == "Inventory" then
        local v25 = script.AddButton:Clone();
        v25.Parent = u23.Overlay;
        u23.AddButton = v25;

        local function addToOffer() -- Line: 195
            -- upvalues: u21 (copy), TradeGui (copy), u23 (copy)
            print("will add to trade ");
            local v26, v27 = u21:CheckClientSideTypeRestricted();

            if v26 then
                require(game.ReplicatedStorage.Gui.MessagePromptBox).Show(v27);

                return;
            end;

            if not u21:CheckTradeLimits() then
                require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("This Sticker cannot be traded.");

                return;
            end;

            local v28, v29 = TradeGui.OtherPlayerCanReceiveTradable(u21);

            if v28 then
                if TradeGui.AddToMyOffer(u21, u23) then
                    u23:SetImageTransparency(0.5);
                    u23.AddButton.Visible = false;
                end;

                return;
            end;

            require(game.ReplicatedStorage.Gui.MessagePromptBox).Show(v29);
        end;

        local function u30() -- Line: 230
            -- upvalues: addToOffer (copy)
            addToOffer();
        end;

        local u31 = false;
        v25.MouseButton1Click:Connect(function() -- Line: 16
            -- upvalues: u31 (ref), u30 (copy)
            if u31 then
                return;
            end;

            u31 = true;
            u30();
            task.wait(0.1);
            u31 = false;
        end);
        u24 = addToOffer;
    elseif u20.TradableGridType == "MyOffer" then
        local u32 = script.SubButton:Clone();
        u32.Parent = u23.Overlay;
        u23.SubButton = u32;

        local function u33() -- Line: 254
            -- upvalues: TradeGui (copy), u21 (copy), u23 (copy), u32 (copy)
            print("will remove from trade ");

            if TradeGui.RemoveFromMyOffer(u21, u23) then
                u32.Visible = false;
            end;
        end;

        local u34 = false;
        u32.MouseButton1Click:Connect(function() -- Line: 16
            -- upvalues: u34 (ref), u33 (copy)
            if u34 then
                return;
            end;

            u34 = true;
            u33();
            task.wait(0.1);
            u34 = false;
        end);

        u24 = function() -- Line: 245, Name: removeFromOffer
            -- upvalues: TradeGui (copy), u21 (copy), u23 (copy), u32 (copy)
            print("will remove from trade ");

            if TradeGui.RemoveFromMyOffer(u21, u23) then
                u32.Visible = false;
            end;
        end;
    end;

    if not p22 then
        local v35 = u20:FirstEmptySlot();
        p22 = not v35 and 1 or v35.Index;
    end;

    u20:AddTileAtIndex(u23, p22);

    return u23;
end;

function u1.UpdateTradablesOld(p36, p37) -- Line: 296
    -- upvalues: u1 (copy)
    local v38 = u1.TradablesToGridParams(p37, p36.NumCols, p36.MinNumSlots);
    local _ = v38.NumCols * v38.NumRows > p36.NumSlots;

    if nil then
    end;
end;

function u1.AssignInventoryTiles(p39, u40) -- Line: 329
    p39:ForEachTile(function(u41) -- Line: 333
        -- upvalues: u40 (copy)
        local Tradable = u41.Tradable;
        local u42 = Tradable and u40[Tradable.IDString];

        if u42 then
            print("tradable already has INVENTORY TILE");
            u41.InventoryTile = u42;
            u42:SetImageTransparency(0.5);
            u42.AddButton.Visible = false;
            u42:DoOnDestroy(function() -- Line: 346
                -- upvalues: u41 (copy), u42 (copy)
                if u41.InventoryTile == u42 then
                    u41.InventoryTile = nil;
                end;
            end);
        end;
    end);
end;

function u1.UpdateTradables(p43, p44, p45) -- Line: 359
    local u46 = {};
    local v47 = {};
    local v48 = {};
    p43:ForEachTile(function(p49) -- Line: 368
        -- upvalues: u46 (copy)
        if p49.Tradable then
            u46[p49.Tradable.IDString] = p49;
        end;
    end);
    local v50 = false;

    if p44 then
        for _, v in ipairs(p44) do
            v47[v.IDString] = v;

            if not u46[v.IDString] then
                table.insert(v48, v);
                v50 = true;
            end;
        end;
    else
        v50 = true;
    end;

    for _, v in pairs(u46) do
        if v47[v.Tradable.IDString] then
            if p43.TradableGridType ~= "Inventory" then
                local _ = p43.TradableGridType == "MyOffer";
            end;
        else
            if p43.IsMyOffer and v.InventoryTile then
                v.InventoryTile:SetImageTransparency(0);
                v.InventoryTile.AddButton.Visible = true;
            end;

            if p43.TradableGridType == "TheirOffer" then
                pcall(function() -- Line: 435
                    -- upvalues: v (copy)
                    local ItemInspector = require(game.ReplicatedStorage.Gui.TradeGui).GetItemInspector();

                    if ItemInspector and ItemInspector.Tile == v then
                        ItemInspector.Tile = nil;
                        ItemInspector.Tradable = nil;
                        ItemInspector:Clear();
                        local TitleBar = script.Parent.TradeAnchorFrame.ItemInspector.TitleBar;
                        ItemInspector.Obj.TitleBar.TitleLabel.Text = TitleBar.TitleLabel.Text;
                        ItemInspector.Obj.TitleBar.TitleShadow.Text = TitleBar.TitleShadow.Text;
                    end;
                end);
            end;

            v:Destroy();
            v50 = true;
        end;
    end;

    local v51 = p43:PackEmptySlots();
    local v52 = #v48 - v51;

    if v52 ~= 0 then
        p43:ResizeToSlotCount(p43.NumSlots + v52);
    end;

    for _, v in ipairs(v48) do
        local u53 = p43:AddTradable(v);
        u53:Pop();

        if p43.IsMyOffer then
            local u54 = p45[v.IDString];
            u53.InventoryTile = u54;
            u54:DoOnDestroy(function() -- Line: 483
                -- upvalues: u53 (copy), u54 (copy)
                if u53.InventoryTile == u54 then
                    u53.InventoryTile = nil;
                end;
            end);
            u54:SetImageTransparency(0.5);
            u54.AddButton.Visible = false;
        end;
    end;

    return v50;
end;

return u1;