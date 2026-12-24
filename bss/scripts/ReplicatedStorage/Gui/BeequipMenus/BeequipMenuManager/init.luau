-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
u1.Singleton = nil;
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
ScreenInfo.ResizeGui(script.CapacityBar);
ScreenInfo.ResizeGui(script.InboxDesc);
ScreenInfo.ResizeGui(script.PermanentDesc);
ScreenInfo.ResizeGui(script.SubStorageButtons);
local u2 = {};

function u1.new(p3, p4, p5) -- Line: 23
    -- upvalues: u1 (copy), u2 (copy)
    local u6 = {
        Menu = nil,
        BeequipInspector = nil,
        RowSet = nil,
        CapacityMeter = nil,
        Parent = nil,
        Children = nil,
        MenuName = p3,
        MenuType = p4
    };
    setmetatable(u6, u1);
    u6.RowSet = require(script.Parent.BeequipRowSet).new(p5, u6, p4);

    if not p5 then
        if p4 then
            if p4 == "Case" then
                u6.RowSet:AssignCaseFetcher();
            elseif p4 == "Storage" then
                u6.RowSet:AssignStorageFetcher();
            elseif p4 == "Permanents" then
                u6.RowSet:AssignPermanentsFetcher();
            elseif p4 == "Inbox" then
                u6.RowSet:AssignInboxFetcher();
            end;
        else
            u6.RowSet:AssignCaseFetcher();
        end;
    end;

    require(game.ReplicatedStorage.ClientStatCache):OnRefresh(function() -- Line: 74
        -- upvalues: u6 (copy)
        u6:Update();
    end);
    u1.Singleton = u6;
    u2[p3] = u6;
    u6.BeequipInspector = require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipInspector).new(p4);

    return u6;
end;

function u1.OpenSingleton() -- Line: 95
    -- upvalues: u1 (copy)
    local Singleton = u1.Singleton;

    if not Singleton then
        return;
    end;

    Singleton.Menu:Open();
end;

function u1.UpdateSingleton() -- Line: 105
    -- upvalues: u1 (copy)
    local Singleton = u1.Singleton;

    if not Singleton then
        return;
    end;

    Singleton:Update();
end;

function u1.UpdateCapacityMeter(p7) -- Line: 115
    local CapacityMeter = p7.CapacityMeter;

    if not CapacityMeter then
        return;
    end;

    local BeequipInfo, v8 = p7.RowSet:GetBeequipInfo();
    CapacityMeter.NumberLabel.Text = #BeequipInfo .. " / " .. tostring(v8);
    CapacityMeter.ButtonUpgrade.Visible = p7.MenuName == "Beequip Storage";
end;

function u1.CreateMenu(u9, p10) -- Line: 130
    -- upvalues: u1 (copy)
    local Menus = require(game.ReplicatedStorage.Menus);
    local Color3_fromRGB_ret = Color3.fromRGB(137, 211, 178);
    u9.Menu = Menus.Make(u9.MenuName, Color3_fromRGB_ret);
    local Menu = u9.Menu;
    Menu.DisplayName = u9.MenuName;
    Menu.RowsUnsized = true;
    Menu.HasTab = p10;
    Menu.Decal = script:WaitForChild("Icon").Texture;
    Menu.BackgroundTransparency = 0;
    Menu.PreserverScrollPosition = true;
    Menu.BlockMouse = true;

    if u9.MenuType == "Case" then
        local BeequipHiveView = require(game.ReplicatedStorage.Beequips.BeequipHiveView);
        table.insert(Menu.OnOpen, function() -- Line: 152
            -- upvalues: BeequipHiveView (copy)
            BeequipHiveView.Init();
            BeequipHiveView.SetVisible(true);
        end);
        table.insert(Menu.OnClose, function() -- Line: 157
            -- upvalues: BeequipHiveView (copy)
            BeequipHiveView.SetVisible(false);
        end);
    end;

    Menu.AddChild(u9.BeequipInspector.Menu);
    Menu.AddRow(function() -- Line: 168
        -- upvalues: u9 (copy)
        return {
            TitleBar = {
                Color = Color3.fromRGB(138, 255, 201),
                Name = u9.MenuName
            }
        };
    end);

    if u9.MenuName == "Beequip Storage" then
        Menu.AddRow(function() -- Line: 177
            -- upvalues: u9 (copy), u1 (ref)
            local u11 = script.SubStorageButtons:Clone();
            u9.AlertLabel = u11["ButtonBeequip Inbox"].ButtonTop.AlertLabel;
            u9:UpdateInboxAlert();

            local function assignButton(u12) -- Line: 185
                -- upvalues: u11 (copy), u1 (ref)
                local v13 = u11:FindFirstChild("Button" .. u12);
                local u14 = false;
                v13.ButtonTop.MouseButton1Click:Connect(function() -- Line: 188
                    -- upvalues: u14 (ref), u1 (ref), u12 (copy)
                    if u14 then
                        return;
                    end;

                    u14 = true;
                    u1.GetByName(u12):Open();
                    task.wait(0.1);
                    u14 = false;
                end);
            end;

            local v15 = u11:FindFirstChild("ButtonBeequip Inbox");
            local u16 = false;
            local u17 = "Beequip Inbox";
            v15.ButtonTop.MouseButton1Click:Connect(function() -- Line: 188
                -- upvalues: u16 (ref), u1 (ref), u17 (copy)
                if u16 then
                    return;
                end;

                u16 = true;
                u1.GetByName(u17):Open();
                task.wait(0.1);
                u16 = false;
            end);
            local v18 = u11:FindFirstChild("ButtonPermanent Beequips");
            local u19 = false;
            local u20 = "Permanent Beequips";
            v18.ButtonTop.MouseButton1Click:Connect(function() -- Line: 188
                -- upvalues: u19 (ref), u1 (ref), u20 (copy)
                if u19 then
                    return;
                end;

                u19 = true;
                u1.GetByName(u20):Open();
                task.wait(0.1);
                u19 = false;
            end);

            return u11;
        end);
    end;

    if u9.MenuName == "Beequip Inbox" then
        Menu.AddRow(function() -- Line: 228
            return script.InboxDesc:Clone();
        end);
    end;

    if u9.MenuName == "Permanent Beequips" then
        Menu.AddRow(function() -- Line: 236
            return script.PermanentDesc:Clone();
        end);
    else
        Menu.AddRow(function() -- Line: 243
            -- upvalues: u9 (copy)
            local v21 = script.CapacityBar:Clone();
            u9.CapacityMeter = v21;

            if u9.MenuName == "Beequip Storage" then
                u9.CapacityMeter.ButtonUpgrade.ButtonTop.MouseButton1Click:Connect(function() -- Line: 249
                    -- upvalues: u9 (ref)
                    local BeequipMenus = require(game.ReplicatedStorage.Gui.BeequipMenus);
                    local _, v22 = u9.RowSet:GetBeequipInfo();

                    if BeequipMenus.MAX_STORAGE_SLOTS <= v22 then
                        require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("You\'ve already unlocked the maximum storage size.");

                        return;
                    end;

                    local v23 = v22 - BeequipMenus.START_STORAGE_SLOTS;
                    local v24 = (math.floor(v23 / BeequipMenus.STORAGE_SLOT_UPGRADE_INTERVAL) + 1) * BeequipMenus.STORAGE_SLOT_UPGRADE_INTERVAL;
                    local v25 = v24 - v23;
                    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
                    local v26 = require(game.ReplicatedStorage.ClientStatCache).Get();
                    local Cost = ItemPackages.GetCost({
                        Category = "Eggs",
                        Type = "BeequipStorageSlot",
                        Amount = v25
                    }, v26);

                    if not Cost then
                        warn("max storage slots exceeded");

                        return;
                    end;

                    local Amount = Cost.Amount;
                    local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
                    local v27 = v24 + BeequipMenus.START_STORAGE_SLOTS;

                    if not ItemPackages.PlayerHas(Cost, v26) then
                        local v28 = "You need " .. NumberCommas(Amount) .. " Tickets to expand storage to " .. v27 .. " slots.";
                        require(game.ReplicatedStorage.Gui.MessagePromptBox).Show(v28);

                        return;
                    end;

                    local v29 = "Expand storage to " .. v27 .. " slots for " .. NumberCommas(Amount) .. " Tickets?";

                    if not require(game.ReplicatedStorage.Gui.QuestionBox).Ask(v29) then
                        return;
                    end;

                    if require(game.ReplicatedStorage.Events).ClientCall("ItemPackageEvent", "Purchase", {
                        Category = "Eggs",
                        Type = "BeequipStorageSlot",
                        Amount = v25
                    }) then
                        u9:Update();

                        return;
                    end;

                    print("was unable to buy slots");
                end);
            end;

            u9:UpdateCapacityMeter();

            return v21;
        end);
    end;

    Menu.AddRow(function() -- Line: 342
        -- upvalues: u9 (copy), Menu (copy)
        local v30 = u9.RowSet:FetchGuiObject(Menu.Frame);
        u9.RowSet:Update();

        return v30;
    end);
    Menu.DoOnClose(function() -- Line: 348
        -- upvalues: u9 (copy)
        u9.CapacityMeter = nil;
        u9.AlertLabel = nil;
        u9.RowSet:DereferenceGuis();
    end);

    return Menu;
end;

function u1.AddChild(p31, p32) -- Line: 358
    if not p31.Children then
        p31.Children = {};
    end;

    table.insert(p31.Children, p32);
    p32.Parent = p31;

    if p31.Menu and p32.Menu then
        p31.Menu.AddChild(p32.Menu);
    end;
end;

function u1.Toggle(p33) -- Line: 372
    p33.Menu.Toggle();
end;

function u1.Open(p34) -- Line: 378
    p34.Menu.Open();
end;

function u1.UpdateInboxAlert(p35) -- Line: 384
    if not p35.AlertLabel then
        return;
    end;

    local v36 = #require(game.ReplicatedStorage.ClientStatCache):Get().Beequips.Inbox > 0;
    p35.AlertLabel.Visible = v36;
end;

function u1.Update(p37) -- Line: 394
    p37.RowSet:Update();
    p37:UpdateCapacityMeter();

    if p37.BeequipInspector then
        p37.BeequipInspector:Update();
    end;

    p37:UpdateInboxAlert();

    if p37.Children then
        for _, v in ipairs(p37.Children) do
            v:Update();
        end;
    end;
end;

function u1.GetByName(p38) -- Line: 420
    -- upvalues: u2 (copy)
    return u2[p38];
end;

function u1.UpdateAll() -- Line: 424
    -- upvalues: u2 (copy)
    for _, v in pairs(u2) do
        if not v.Parent then
            v:Update();
        end;
    end;
end;

return u1;