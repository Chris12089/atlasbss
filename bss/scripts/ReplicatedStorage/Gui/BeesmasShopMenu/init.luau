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

function u2.Create() -- Line: 85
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

    local function makeBundleRow(u5) -- Line: 106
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

        local v9 = Default:Clone();
        v9.Icon.Image = u7.Icon;
        local DisplayName = u7.DisplayName;
        v9.Title.TextScaled = false;
        v9.Title.Text = DisplayName;
        v9.Title.TextScaled = not v9.Title.TextFits;
        local Description = u7:GetDescription(v6);
        v9.Description.TextScaled = false;
        v9.Description.Text = Description;
        v9.Description.TextScaled = string.len(Description) > 80;
        local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
        local Cost = u7.Cost;
        local ProtoCost = v9.CostFrame.ProtoCost;
        local EggTypes = require(game.ReplicatedStorage.EggTypes);
        local Position = ProtoCost.Position;
        local v10 = {};

        for i, v in ipairs(Cost) do
            local v11 = EggTypes.Get(v.Type);

            if not v11 then
                error("no eggtype type " .. v.Type);
            end;

            local v12 = ProtoCost:Clone();
            v12.Image = v11.Icon;
            v12.TextLabel.Text = "x" .. NumberCommas(v.Amount);
            v12.Position = Position + UDim2.new((i - 1) * ProtoCost.Size.X.Scale * 1.1, 0, 0, 0);
            table.insert(v10, 1, v12);
        end;

        for _, v in ipairs(v10) do
            v.Parent = v9.CostFrame;
        end;

        ProtoCost:Destroy();

        if v8 then
            v9.Shadeout.BackgroundTransparency = 0.6;
            v9.BuyButton.AutoButtonColor = false;
        else
            v9.Shadeout.BackgroundTransparency = 1;
            v9.BuyButton.AutoButtonColor = true;

            local function buttonPress() -- Line: 206
                -- upvalues: u4 (ref), u7 (copy), u5 (copy), Events (ref), u2 (ref)
                if u4 then
                    return;
                end;

                u4 = true;

                if require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Purchase " .. u7.DisplayName .. "?") then
                    local v13 = {
                        Category = "Bundle",
                        Amount = 1,
                        Type = u5
                    };
                    require(game.ReplicatedStorage.ItemPackages);
                    local v14 = Events.ClientCall("ItemPackageEvent", "Purchase", v13);
                    local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);

                    if v14 then
                        script.ChaChing:Play();
                        u2.Update();
                    else
                        AlertBoxes:Push("Can\'t afford " .. u7.DisplayName, nil, "Red", true, false);
                    end;
                end;

                task.wait(0.25);
                u4 = false;
            end;

            if game:GetService("UserInputService").TouchEnabled then
                v9.BuyButton.TouchTap:connect(buttonPress);
            else
                v9.BuyButton.MouseButton1Click:connect(buttonPress);
            end;
        end;

        if string.len(v9.Subtext.Text) >= 49 then
            v9.Subtext.TextScaled = true;
        end;

        return v9;
    end;

    u3.AddRow(function() -- Line: 270
        return script.DescriptionRow:Clone();
    end);

    for _, v in ipairs(XMAS_SORTED_LIST_26) do
        u3.AddRow(function() -- Line: 273
            -- upvalues: makeBundleRow (copy), v (copy)
            return makeBundleRow(v);
        end);
    end;

    ClientStatCache:OnRefresh(function() -- Line: 276
        -- upvalues: u2 (ref)
        u2.Update();
    end);

    return u3;
end;

function u2.Update() -- Line: 285
    -- upvalues: u3 (ref)
    if u3 and u3.IsOpen then
        u3.ConstructContent();
    end;
end;

function u2.CreateTab() -- Line: 297
    -- upvalues: u3 (ref), ScreenInfo (copy)
    if not u3 then
        error("no beesmas shop menu");
    end;

    local Frame = u3.Frame;

    if not Frame then
        error("beesmas shop menu has no frame");
    end;

    local u15 = script.BeesmasShopTab:Clone();
    ScreenInfo.ResizeGui(u15);

    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        u15.Visible = false;
    end;

    u15.Position = UDim2.new(0, -0.5 * u15.Size.X.Offset * 1.2, 0.5, 0);
    u15.Parent = Frame;
    u15.MouseButton1Click:Connect(function() -- Line: 322
        -- upvalues: u3 (ref)
        u3.Toggle();
    end);
    local Value2 = game.ReplicatedStorage.Xmas2026Deadline.Value;
    task.spawn(function() -- Line: 331
        -- upvalues: Value2 (copy), u15 (copy)
        task.wait();
        local TimeString = require(game.ReplicatedStorage.TimeString);

        while true do
            local v16 = Value2 - os.time();

            if v16 <= 0 then
                break;
            end;

            u15.Timer.Text = TimeString(v16, false);
            task.wait(1);
        end;

        u15.Timer.Text = "";
    end);
end;

return u2;