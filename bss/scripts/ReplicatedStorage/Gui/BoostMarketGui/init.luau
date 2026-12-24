-- Decompiled with Potassium's decompiler.

local u1 = {};
local Events = require(game.ReplicatedStorage.Events);
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
local TimeString = require(game.ReplicatedStorage.TimeString);
local OsTime = require(game.ReplicatedStorage.OsTime);
local u2 = {};
local u3 = false;
local u4 = 0;
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = nil;
local u10 = nil;
local u11 = {};
local u12 = false;

function u1.DeleteRows() -- Line: 40
    -- upvalues: u11 (ref)
    for _, v in ipairs(u11) do
        v.Gui:Destroy();
    end;

    u11 = {};
end;

function u1.InitToLoadingScreen() -- Line: 54
end;

function u1.GetCooldownRemaining() -- Line: 60
    -- upvalues: u10 (ref), OsTime (copy)
    if not u10 then
        error("cannot get cooldown remaining if no market");

        return nil;
    end;

    local StatTools = require(game.ReplicatedStorage.StatTools);
    local v13 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v14 = StatTools.GetLastCooldownTime(v13, "BMBuy" .. u10) or 0;

    return 1800 - (OsTime() - v14);
end;

function u1.UpdateBuyButtons(p15) -- Line: 85
    -- upvalues: u10 (ref), u1 (copy), u2 (copy), u11 (ref), NumberCommas (copy), u12 (ref), Events (copy)
    if not u10 then
        return nil;
    end;

    local v16 = p15 or u1.GetCooldownRemaining();
    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
    local u17 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v18 = u2[u10];
    local v19 = {};

    for i, v in ipairs(u11) do
        local Boost = v.Boost;
        local v20 = i;
        local v21 = v;
        local u22 = nil;

        for _, v2 in ipairs(v18.Boosts) do
            if v2.Buff == Boost.Buff then
                v21.Boost = v2;
                u22 = v2;
                break;
            end;
        end;

        if u22 then
            table.insert(v19, v21);
            local Gui = v21.Gui;
            Gui.SoldLbl.Text = "Recently Sold: " .. NumberCommas(u22.Sales - 1);
            local v23 = require(game.ReplicatedStorage.Buffs).Get(u22.Buff);
            Gui.Icon.Image = v23.Icon;
            local v24, v25;

            if u22.Change > 0 then
                v24 = "+" .. u22.Change;
                v25 = Color3.fromRGB(24, 182, 43);
            elseif u22.Change < 0 then
                v24 = u22.Change;
                v25 = Color3.fromRGB(195, 53, 61);
            else
                v25 = Color3.fromRGB(92, 91, 98);
                v24 = "-";
            end;

            Gui.ChangeIconLbl.Text = v24;
            Gui.ChangeIconLbl.TextColor3 = v25;
            local math_max_ret = math.max(1, 10 - (v20 - 1));

            if math_max_ret > 0 then
                local v26 = math_max_ret .. " Ticket";

                if math_max_ret > 1 then
                    v26 = v26 .. "s";
                end;

                Gui.BuyButton.Text = "Buy For " .. v26 .. " and " .. NumberCommas(u22.Cost) .. " Honey";
            else
                Gui.BuyButton.Text = "Buy For " .. NumberCommas(u22.Cost) .. " Honey";
            end;

            local u27 = {
                Category = "Honey",
                Amount = u22.Cost
            };
            local u28 = {
                Category = "Eggs",
                Type = "Ticket",
                Amount = math_max_ret
            };

            local function playerCanAfford() -- Line: 158
                -- upvalues: ItemPackages (copy), u27 (copy), u17 (copy), math_max_ret (copy), u28 (copy)
                local v29 = ItemPackages.PlayerHas(u27, u17) and (math_max_ret <= 0 and true or ItemPackages.PlayerHas(u28, u17));

                return v29;
            end;

            local BuyButton = Gui.BuyButton;
            BuyButton.MouseButton1Click:Connect(function() -- Line: 164
                -- upvalues: u12 (ref), u22 (ref), u1 (ref), ItemPackages (copy), u27 (copy), u17 (copy), math_max_ret (copy), u28 (copy), Events (ref), u10 (ref)
                if u12 then
                    return;
                end;

                u12 = true;
                ({
                    Category = "Honey"
                }).Amount = u22.Cost;

                if u1.GetCooldownRemaining() <= 0 then
                    local v30 = ItemPackages.PlayerHas(u27, u17) and (math_max_ret <= 0 and true or ItemPackages.PlayerHas(u28, u17));

                    if v30 then
                        Events.ClientCall("BoostMarketEvent", {
                            Action = "PurchaseBoost",
                            MarketName = u10,
                            Boost = u22.Buff
                        });
                        script.ChaChing:Play();
                    end;
                end;

                task.wait(0.2);
                u12 = false;
            end);

            if v16 <= 0 then
                local v31 = ItemPackages.PlayerHas(u27, u17) and (math_max_ret <= 0 and true or ItemPackages.PlayerHas(u28, u17));

                if v31 then
                    BuyButton.BackgroundTransparency = 0;
                    BuyButton.BackgroundColor3 = Color3.fromRGB(94, 255, 128);
                    BuyButton.BorderColor3 = Color3.fromRGB(99, 185, 120);
                    BuyButton.TextTransparency = 0;
                    BuyButton.AutoButtonColor = true;
                else
                    BuyButton.BackgroundTransparency = 0.5;
                    BuyButton.BackgroundColor3 = Color3.fromRGB(201, 39, 28);
                    BuyButton.BorderColor3 = Color3.fromRGB(110, 45, 39);
                    BuyButton.TextTransparency = 0.5;
                    BuyButton.AutoButtonColor = false;
                end;
            else
                BuyButton.BackgroundTransparency = 0.5;
                BuyButton.BackgroundColor3 = Color3.fromRGB(201, 39, 28);
                BuyButton.BorderColor3 = Color3.fromRGB(110, 45, 39);
                BuyButton.TextTransparency = 0.5;
                BuyButton.AutoButtonColor = false;
            end;
        else
            v21.Gui:Destroy();
        end;
    end;
end;

function u1.InitToMarket(p32) -- Line: 218
    -- upvalues: u10 (ref), u2 (copy), u1 (copy), Events (copy), u8 (ref), u9 (ref), u6 (ref), u11 (ref)
    if u10 == p32 then
        return;
    end;

    local v33 = u2[p32];
    u1.DeleteRows();

    if not v33 then
        u1.InitToLoadingScreen();
        Events.ClientCall("BoostMarketEvent", {
            Action = "FetchSummary",
            MarketName = p32
        });

        return;
    end;

    u10 = p32;
    local v34 = require(game.ReplicatedStorage.AgeString)(require(game.ReplicatedStorage.OsTime)() - v33.LastUpdateTime, true);
    u8.Text = "Last Updated:\n" .. (v34 == "Newborn" and ">1 Hour Ago" or v34 .. " Ago");
    local Buffs = require(game.ReplicatedStorage.Buffs);
    require(game.ReplicatedStorage.ItemPackages);
    require(game.ReplicatedStorage.ClientStatCache):Get();

    for i, v in ipairs(v33.Boosts) do
        local v35 = u9:Clone();
        v35.TitleLbl.Text = i .. ") " .. v.Buff;
        v35.DescLbl.Text = Buffs.GetDesc(v.Buff, nil, true);
        v35.Parent = u6;
        table.insert(u11, {
            Boost = v,
            Gui = v35
        });
    end;

    u1.Update();
    local Offset = u9.Size.Y.Offset;
    local v36 = 0.05 * Offset;

    for i, v in ipairs(u11) do
        v.Gui.Position = UDim2.new(u9.Position.X.Scale, 0, 0, v36 + (i - 1) * (Offset + v36));
    end;

    u6.CanvasSize = UDim2.new(1, 0, 0, #u11 * (Offset + v36) + v36);
end;

function u1.IsOpen() -- Line: 314
    -- upvalues: u3 (ref)
    return u3;
end;

function u1.Update() -- Line: 319
    -- upvalues: u1 (copy), u7 (ref), TimeString (copy)
    local CooldownRemaining = u1.GetCooldownRemaining();

    if CooldownRemaining <= 0 then
        u7.Visible = false;
    else
        u7.Text = "(On Cooldown: " .. TimeString((math.floor(CooldownRemaining + 0.5))) .. ")";
        u7.Visible = true;
    end;

    u1.UpdateBuyButtons(CooldownRemaining);
end;

function u1.Open() -- Line: 336
    -- upvalues: u5 (ref), u3 (ref), u4 (ref), u1 (copy)
    u5.Visible = true;
    u3 = true;
    u4 = u4 + 1;
    local u37 = u4;
    task.spawn(function() -- Line: 343
        -- upvalues: u37 (copy), u4 (ref), u1 (ref)
        while task.wait(1) do
            if u37 ~= u4 then
                return;
            end;

            u1.Update();
        end;
    end);
end;

function u1.OpenMarket(p38) -- Line: 353
    -- upvalues: u3 (ref), u1 (copy)
    if u3 then
        return;
    end;

    u1.InitToMarket(p38);
    u1.Open();
end;

function u1.Close() -- Line: 363
    -- upvalues: u3 (ref), u5 (ref), u4 (ref), u10 (ref), u11 (ref)
    u3 = false;
    u5.Visible = false;
    u4 = u4 + 1;
    u10 = nil;

    for _, v in ipairs(u11) do
        v.Gui:Destroy();
    end;

    u11 = {};
end;

function u1.Init(p39) -- Line: 380
    -- upvalues: u5 (ref), u6 (ref), u7 (ref), u8 (ref), u9 (ref), u1 (copy), u2 (copy), u10 (ref), Events (copy)
    u5 = p39:WaitForChild("BoostMarket");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(u5);
    local Box = u5:WaitForChild("Box");
    u6 = Box:WaitForChild("BoxBackground"):WaitForChild("ScrollingFrame");
    u6.ScrollingDirection = Enum.ScrollingDirection.Y;
    u7 = Box:WaitForChild("CooldownLbl");
    u8 = Box:WaitForChild("LastUpdateLbl");
    u9 = u6:WaitForChild("BuffRow");
    u9.Parent = nil;
    Box.CloseButton.MouseButton1Click:Connect(function() -- Line: 399
        -- upvalues: u1 (ref)
        u1.Close();
    end);
    local u42 = {
        UpdateSummary = function(p40) -- Line: 409
            -- upvalues: u2 (ref), u10 (ref), u1 (ref)
            u2[p40.MarketName] = p40.Summary;

            if p40.MarketName == u10 then
                u1.Update();

                return;
            end;

            u1.InitToMarket(p40.MarketName);
        end,

        RegisterPurchase = function(p41) -- Line: 426
            -- upvalues: u1 (ref)
            u1.Update();
        end
    };
    Events.ClientListen("BoostMarketEvent", function(p43) -- Line: 436
        -- upvalues: u42 (copy)
        u42[p43.Action](p43);
    end);
end;

return u1;