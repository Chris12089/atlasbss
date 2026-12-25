-- Decompiled with Potassium's decompiler.

local Menus = require(game.ReplicatedStorage.Menus);
require(game.ReplicatedStorage.ClientStatCache);
local Events = require(game.ReplicatedStorage.Events);
require(game.ReplicatedStorage.RobuxDeals);
game:GetService("GamePassService");
local ChinaPolicyService = require(game.ReplicatedStorage.ChinaPolicyService);
ChinaPolicyService:WaitForReady();
ChinaPolicyService:IsActive();
local Value = script:WaitForChild("Color").Value;
local Row = script:WaitForChild("Row");
local u1 = {
    Default = script:WaitForChild("Row")
};
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local u2 = {};

for _, v in pairs(u1) do
    ScreenInfo.ResizeGui(v);
end;

ScreenInfo.ResizeGui(script.DescriptionRow);
local u3 = nil;
local u4 = false;
local XMAS_SORTED_LIST_26 = require(game.ReplicatedStorage.BundleTypes).XMAS_SORTED_LIST_26;

function u2.Create() -- Line: 109
    -- upvalues: u3 (ref), Menus (copy), Value (copy), Row (copy), u1 (copy), ScreenInfo (copy), u4 (ref), Events (copy), u2 (copy), XMAS_SORTED_LIST_26 (copy)
    u3 = Menus.Make("BeesmasShop", Value);
    u3.Decal = "rbxassetid://1436824376";
    u3.BackgroundTransparency = 0.2;
    u3.RowSize = Row.Size;
    u3.OpenRightToLeft = true;
    u3.PreserveScrollPosition = true;
    Value:lerp(Color3.fromRGB(255, 255, 255), 0.25);
    local BundleTypes = require(game.ReplicatedStorage.BundleTypes);
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);

    local function makeBundleRow(u5) -- Line: 130
        -- upvalues: ClientStatCache (copy), BundleTypes (copy), u1 (ref), ScreenInfo (ref), u4 (ref), Events (ref), u2 (ref)
        local v6 = ClientStatCache:Get();
        local u7 = BundleTypes.Get(u5);

        if not u7 then
            error("no bundle named " .. tostring(u5));
        end;

        local v8 = u7:PlayerStatsLimitExceeded(v6) and true or not u7:CanGiveToPlayerStats(v6);
        local Default = u1.Default;

        if not Default then
            Default = script:FindFirstChild("Default");
            ScreenInfo.ResizeGui(Default);
            u1.Default = Default;
        end;

        local u9 = Default:Clone();
        u9.Icon.Image = u7.Icon;
        local success, result = pcall(function() -- Line: 168
            -- upvalues: u9 (ref), u7 (copy), u5 (copy)
            return require(game.ReplicatedStorage.Gui.CatalogIcons).Show(u9.Icon, u7, u5);
        end);
        local v10;

        if success then
            v10 = result == true;
        else
            v10 = success;
        end;

        if not success then
            warn("[BeesmasShopMenu] The icon of \"" .. tostring(u5) .. "\" could not be made, so its offer shows its one picture: " .. tostring(result));
            u9.Icon.Image = u7.Icon;
        end;

        local IconCycle = u7.IconCycle;

        if IconCycle and (#IconCycle > 1 and not v10) then
            task.spawn(function() -- Line: 184
                -- upvalues: u9 (ref), IconCycle (copy)
                local v11 = 0;

                while not u9.Parent and v11 < 5 do
                    v11 = v11 + task.wait();
                end;

                local Icon = u9.Icon;
                local v12 = 1;

                while u9.Parent do
                    task.wait(1);

                    if not u9.Parent then
                        break;
                    end;

                    v12 = v12 % #IconCycle + 1;
                    Icon.Image = IconCycle[v12];
                end;
            end);
        end;

        local DisplayName = u7.DisplayName;
        u9.Title.TextScaled = false;
        u9.Title.Text = DisplayName;
        u9.Title.TextScaled = not u9.Title.TextFits;
        local Description = u7:GetDescription(v6);
        u9.Description.TextScaled = false;
        u9.Description.Text = Description;
        u9.Description.TextScaled = string.len(Description) > 80;
        local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
        local Cost = u7.Cost;
        local ProtoCost = u9.CostFrame.ProtoCost;
        local EggTypes = require(game.ReplicatedStorage.EggTypes);
        local Position = ProtoCost.Position;
        local v13 = {};

        for i, v in ipairs(Cost) do
            local v14 = EggTypes.Get(v.Type);

            if not v14 then
                error("no eggtype type " .. v.Type);
            end;

            local v15 = ProtoCost:Clone();
            v15.Image = v14.Icon;
            v15.TextLabel.Text = "x" .. NumberCommas(v.Amount);
            v15.Position = Position + UDim2.new((i - 1) * ProtoCost.Size.X.Scale * 1.1, 0, 0, 0);
            table.insert(v13, 1, v15);
        end;

        for _, v in ipairs(v13) do
            v.Parent = u9.CostFrame;
        end;

        ProtoCost:Destroy();

        if v8 then
            u9.Shadeout.BackgroundTransparency = 0.6;
            u9.BuyButton.AutoButtonColor = false;
        else
            u9.Shadeout.BackgroundTransparency = 1;
            u9.BuyButton.AutoButtonColor = true;

            local function buttonPress() -- Line: 265
                -- upvalues: u4 (ref), u7 (copy), u5 (copy), Events (ref), u2 (ref)
                if u4 then
                    return;
                end;

                u4 = true;

                if require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Purchase " .. u7.DisplayName .. "?") then
                    local v16 = {
                        Category = "Bundle",
                        Amount = 1,
                        Type = u5
                    };
                    require(game.ReplicatedStorage.ItemPackages);
                    local v17 = Events.ClientCall("ItemPackageEvent", "Purchase", v16);
                    local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);

                    if v17 then
                        script.ChaChing:Play();
                        pcall(function() -- Line: 287
                            -- upvalues: u5 (ref)
                            require(game.ReplicatedStorage.Gui.CatalogIcons).Bought(u5);
                        end);
                        pcall(function() -- Line: 295
                            require(game.ReplicatedStorage.Gui.CatalogBeeBear).Cheer();
                        end);
                        u2.Update();
                    else
                        AlertBoxes:Push("Can\'t afford " .. u7.DisplayName, nil, "Red", true, false);
                    end;
                end;

                task.wait(0.25);
                u4 = false;
            end;

            if game:GetService("UserInputService").TouchEnabled then
                u9.BuyButton.TouchTap:connect(buttonPress);
            else
                u9.BuyButton.MouseButton1Click:connect(buttonPress);
            end;
        end;

        if string.len(u9.Subtext.Text) >= 49 then
            u9.Subtext.TextScaled = true;
        end;

        return u9;
    end;

    u3.AddRow(function() -- Line: 344
        return script.DescriptionRow:Clone();
    end);

    for _, v in ipairs(XMAS_SORTED_LIST_26) do
        u3.AddRow(function() -- Line: 347
            -- upvalues: makeBundleRow (copy), v (copy)
            return makeBundleRow(v);
        end);
    end;

    ClientStatCache:OnRefresh(function() -- Line: 350
        -- upvalues: u2 (ref)
        u2.Update();
    end);

    return u3;
end;

function u2.Update() -- Line: 359
    -- upvalues: u3 (ref)
    if u3 and u3.IsOpen then
        u3.ConstructContent();
    end;
end;

function u2.CreateTab() -- Line: 371
    -- upvalues: u3 (ref), ScreenInfo (copy)
    if not u3 then
        error("no beesmas shop menu");
    end;

    local Frame = u3.Frame;

    if not Frame then
        error("beesmas shop menu has no frame");
    end;

    local u18 = script.BeesmasShopTab:Clone();
    ScreenInfo.ResizeGui(u18);

    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        u18.Visible = false;
    end;

    u18.Position = UDim2.new(0, -0.5 * u18.Size.X.Offset * 1.2, 0.5, 0);
    u18.Parent = Frame;
    u18.MouseButton1Click:Connect(function() -- Line: 396
        -- upvalues: u3 (ref)
        u3.Toggle();
    end);
    local Value2 = game.ReplicatedStorage.Xmas2026Deadline.Value;
    task.spawn(function() -- Line: 405
        -- upvalues: Value2 (copy), u18 (copy)
        task.wait();
        local TimeString = require(game.ReplicatedStorage.TimeString);

        while true do
            local v19 = Value2 - os.time();

            if v19 <= 0 then
                break;
            end;

            u18.Timer.Text = TimeString(v19, false);
            task.wait(1);
        end;

        u18.Timer.Text = "";
    end);
end;

return u2;