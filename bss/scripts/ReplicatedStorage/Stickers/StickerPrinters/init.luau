-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;
local u3 = nil;
u1.USE_COOLDOWN = 3600;
local u4 = { {
        Egg = "Basic",
        Pool = "Basic Egg"
    }, {
        Egg = "Silver",
        Pool = "Silver Egg"
    }, {
        Egg = "Gold",
        Pool = "Gold Egg"
    }, {
        Egg = "Diamond",
        Pool = "Diamond Egg"
    }, {
        Egg = "Mythic",
        Pool = "Mythic Egg"
    }, {
        Egg = "Star",
        Pool = "Star Egg"
    }, {
        Egg = "GiftedSilver",
        Pool = "Gifted Silver Egg"
    }, {
        Egg = "GiftedGold",
        Pool = "Gifted Gold Egg"
    }, {
        Egg = "GiftedDiamond",
        Pool = "Gifted Diamond Egg"
    }, {
        Egg = "GiftedMythic",
        Pool = "Gifted Mythic Egg"
    } };

function u1.ToggleGui() -- Line: 48
    -- upvalues: u2 (ref), u1 (copy)
    if u2 then
        u1.HideGui();

        return;
    end;

    u1.ShowGui();
end;

function u1.ShowGui() -- Line: 56
    -- upvalues: u3 (ref), u2 (ref), u1 (copy), u4 (copy)
    if u3 then
        return;
    end;

    if u2 then
        return;
    end;

    local u5 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not u5 then
        return;
    end;

    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    local ScreenGui = ScreenInfo.GetScreenGui();
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.DisablePlayerMovement();
    local u6 = 0;
    CameraTools.EnableBlur("StickerPrinter", function() -- Line: 73
        -- upvalues: u6 (ref), u1 (ref)
        u6 = u6 + 1;
        print("called close callback ", u6);
        u1.HideGui();
    end);
    u2 = script.StickerPrinterGui:Clone();
    ScreenInfo.ResizeGui(u2);
    u2.Parent = ScreenGui:FindFirstChild("MiscPopUpFrame", true);
    local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);

    if GamepadUtil.UseGamepadUI() then
        GamepadUtil.DisableYMenuSelect();
        GamepadUtil.EnableCursor(u2);
    end;

    if game:GetService("UserInputService").GamepadEnabled then
        game:GetService("ContextActionService"):BindAction("StickerPrinterGamepadClose", function(p7, p8, p9) -- Line: 100
            -- upvalues: u2 (ref), u1 (ref)
            if p8 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            if not u2 then
                return Enum.ContextActionResult.Pass;
            end;

            u1.HideGui();
        end, false, Enum.KeyCode.ButtonB);
    end;

    local script_StickerPrinterPools = require(script.StickerPrinterPools);
    local EggTypes = require(game.ReplicatedStorage.EggTypes);
    local GuiTile = require(game.ReplicatedStorage.Gui.GuiTile);
    local StickerTypes = require(game.ReplicatedStorage.Stickers.StickerTypes);
    local StickerTile = require(game.ReplicatedStorage.Gui.StickerTile);
    local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
    local EggSelectedImage = u2:FindFirstChild("EggSelectedImage", true);
    EggSelectedImage.ImageTransparency = 1;
    local CloseButton = u2:FindFirstChild("CloseButton", true);
    local ButtonConfirm = u2:FindFirstChild("ButtonConfirm", true);
    ButtonConfirm.ButtonTop.BackgroundTransparency = 0.75;
    ButtonConfirm.ButtonTop.TextLabel.TextTransparency = 0.5;
    ButtonConfirm.ButtonTop.AutoButtonColor = false;

    local function assignButton(p10, u11) -- Line: 130
        local u12 = false;
        p10.MouseButton1Click:Connect(function() -- Line: 132
            -- upvalues: u12 (ref), u11 (copy)
            if u12 then
                return;
            end;

            u12 = true;
            u11();
            task.wait(0.1);
            u12 = false;
        end);
    end;

    local ButtonCooldown = u2:FindFirstChild("ButtonCooldown", true);
    local StickerPrinters = require(game.ReplicatedStorage.Stickers.StickerPrinters);
    local v13, u14 = require(game.ReplicatedStorage.ClientStatTools).CheckCooldown("StickerPrinter", StickerPrinters.USE_COOLDOWN);

    if v13 then
        ButtonCooldown.Visible = false;
    else
        ButtonCooldown.Visible = true;
        local OsTime = require(game.ReplicatedStorage.OsTime);
        local TimeString = require(game.ReplicatedStorage.TimeString);
        local TextLabel = ButtonCooldown:FindFirstChild("TextLabel", true);

        local function updateCDText() -- Line: 161
            -- upvalues: OsTime (copy), u14 (copy), StickerPrinters (copy), ButtonCooldown (copy), TimeString (copy), TextLabel (copy)
            local v15 = OsTime() - u14;
            local v16 = StickerPrinters.USE_COOLDOWN - v15;

            if v16 <= 0 then
                ButtonCooldown.Visible = false;

                return true;
            end;

            TextLabel.Text = TimeString((math.max(1, v16)));

            return false;
        end;

        local v17 = OsTime() - u14;
        local v18 = StickerPrinters.USE_COOLDOWN - v17;

        if v18 <= 0 then
            ButtonCooldown.Visible = false;
        else
            TextLabel.Text = TimeString((math.max(1, v18)));
        end;

        task.spawn(function() -- Line: 187
            -- upvalues: u2 (ref), OsTime (copy), u14 (copy), StickerPrinters (copy), ButtonCooldown (copy), TimeString (copy), TextLabel (copy)
            while task.wait(1) do
                if not u2 then
                    return;
                end;

                local v19 = OsTime() - u14;
                local v20 = StickerPrinters.USE_COOLDOWN - v19;
                local v21;

                if v20 <= 0 then
                    ButtonCooldown.Visible = false;
                    v21 = true;
                else
                    TextLabel.Text = TimeString((math.max(1, v20)));
                    v21 = false;
                end;

                if v21 then
                    return;
                end;
            end;
        end);
    end;

    local HideGui = StickerPrinters.HideGui;
    local u22 = false;
    CloseButton.MouseButton1Click:Connect(function() -- Line: 132
        -- upvalues: u22 (ref), HideGui (copy)
        if u22 then
            return;
        end;

        u22 = true;
        HideGui();
        task.wait(0.1);
        u22 = false;
    end);
    local PossibleStickersFrame = u2:FindFirstChild("PossibleStickersFrame", true);
    local OddsTxtLabel = u2:FindFirstChild("OddsTxtLabel", true);
    local u23 = OddsTxtLabel:Clone();
    OddsTxtLabel:Destroy();
    local u24 = false;
    local u25 = nil;
    local u26 = nil;

    local function setEggSelected(p27, p28, p29) -- Line: 219
        -- upvalues: u26 (ref), u24 (ref), EggSelectedImage (copy), ButtonConfirm (copy), PossibleStickersFrame (copy), u25 (ref), StickerTypes (copy), StickerTile (copy), u23 (copy), NumberCommas (copy)
        if p27 == u26 then
            return;
        end;

        local v30 = require(game.ReplicatedStorage.ClientStatCache):Get();

        if not v30 then
            return;
        end;

        u24 = p27 ~= nil and require(game.ReplicatedStorage.ItemPackages).PlayerHas(p28.Cost, v30);
        EggSelectedImage.ImageTransparency = p27 == nil and 1 or (u24 and 0 or 0.5);

        if u24 then
            ButtonConfirm.ButtonTop.BackgroundTransparency = 0;
            ButtonConfirm.ButtonTop.TextLabel.TextTransparency = 0;
            ButtonConfirm.ButtonTop.AutoButtonColor = true;
        else
            ButtonConfirm.ButtonTop.BackgroundTransparency = 0.75;
            ButtonConfirm.ButtonTop.TextLabel.TextTransparency = 0.5;
            ButtonConfirm.ButtonTop.AutoButtonColor = false;
        end;

        for _, child in ipairs(PossibleStickersFrame:GetChildren()) do
            if not child:IsA("UIGridLayout") then
                child:Destroy();
            end;
        end;

        u26 = p27;
        u25 = p28;
        EggSelectedImage.Image = p29.Icon;
        local v31 = {};

        for i, v in pairs(p28.StickerPool) do
            table.insert(v31, {
                Odds = v / p28.TotalOdds,
                Type = i
            });
        end;

        table.sort(v31, function(p32, p33) -- Line: 279
            return p32.Odds > p33.Odds;
        end);

        for _, v in ipairs(v31) do
            local Odds = v.Odds;
            local Type = v.Type;
            local v34 = StickerTypes.Get(Type);

            if not v34 then
                warn("no sticker named ", Type);
            end;

            local v35 = StickerTile.new();
            v35:GrowOnHover();
            v35:SetStickerType(Type);
            local v36 = u23:Clone();
            v36.Parent = v35.Overlay;
            local v37 = math.floor(Odds * 1000000) / 10000;
            v36.Text = tostring(v37) .. "%";
            local _ = Odds / p28.TotalOdds;
            local v38 = math.floor(1 / Odds * 10000) / 10000 + 0.5;
            local v39 = "(About 1 in " .. NumberCommas((math.floor(v38))) .. ")";
            v35.Obj.Parent = PossibleStickersFrame;

            if v34.CosmeticType == "Sticker" then
                Type = Type .. " Sticker";
            end;

            local u40 = require(game.ReplicatedStorage.Gui.MouseoverBox).Register(v35.Obj, Type .. "\n" .. v39);
            local u41 = nil;
            u41 = v35.Obj.Destroying:Connect(function() -- Line: 325
                -- upvalues: u41 (ref), u40 (copy)
                if not u41 then
                    return;
                end;

                u41:Disconnect();

                for _, v2 in u40 do
                    v2:Disconnect();
                end;
            end);
        end;

        local AbsoluteContentSize = PossibleStickersFrame.UIGridLayout.AbsoluteContentSize;
        PossibleStickersFrame.CanvasSize = UDim2.new(0, AbsoluteContentSize.X, 0, AbsoluteContentSize.Y + 24);
    end;

    local function u47() -- Line: 341
        -- upvalues: u26 (ref), u3 (ref), u24 (ref), u25 (ref)
        if not u26 then
            return;
        end;

        if u3 then
            return;
        end;

        if not u24 then
            print("cant sent egg selected");

            return;
        end;

        if require(game.ReplicatedStorage.Stickers.StickerPrinters.StickerPrinterAnimator).IsAnimating then
            require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("The Sticker Printer is currently printing. Please wait a few seconds and try again.");

            return;
        end;

        local StickerPrinters2 = require(game.ReplicatedStorage.Stickers.StickerPrinters);
        local v42, v43 = require(game.ReplicatedStorage.ClientStatTools).CheckCooldown("StickerPrinter", StickerPrinters2.USE_COOLDOWN);

        if not v42 then
            local v44 = require(game.ReplicatedStorage.OsTime)() - v43;
            local math_max_ret = math.max(1, StickerPrinters2.USE_COOLDOWN - v44);
            local v45 = "You can only print 1 sticker per hour. (Cooldown remaining: " .. require(game.ReplicatedStorage.TimeString)(math_max_ret) .. ")";
            require(game.ReplicatedStorage.Gui.MessagePromptBox).Show(v45);

            return;
        end;

        local v46 = "Spend a " .. require(game.ReplicatedStorage.EggTypes).Get(u26).DisplayName .. " to receive a random Sticker?";

        if not require(game.ReplicatedStorage.Gui.QuestionBox).Ask(v46) then
            return;
        end;

        u3 = true;
        require(game.ReplicatedStorage.Events).ClientCall("StickerPrinterActivate", u25.Name);
        StickerPrinters2.HideGui();
    end;

    local u48 = false;
    ButtonConfirm.ButtonTop.MouseButton1Click:Connect(function() -- Line: 132
        -- upvalues: u48 (ref), u47 (copy)
        if u48 then
            return;
        end;

        u48 = true;
        u47();
        task.wait(0.1);
        u48 = false;
    end);
    local EggsFrame = u2:FindFirstChild("EggsFrame", true);
    local GuiTile2 = EggsFrame:FindFirstChild("GuiTile");
    local Size = GuiTile2.Size;
    GuiTile2:Destroy();
    local u49 = 0;

    local function pushEggButton(u50) -- Line: 409
        -- upvalues: script_StickerPrinterPools (copy), GuiTile (copy), GuiTile2 (copy), EggTypes (copy), setEggSelected (copy), Size (copy), EggsFrame (copy), u5 (copy), u49 (ref)
        local u51 = script_StickerPrinterPools.Get(u50.Pool);

        if not u51 then
            return;
        end;

        local Cost = u51.Cost;
        local v52 = GuiTile.new({
            TileSize = GuiTile2.Size.X.Offset
        });
        v52:IsolateImage();
        v52:GrowOnHover();
        local u53 = EggTypes.Get(u50.Egg);
        v52:SetImage(u53.Icon);
        v52:DoOnPress(function() -- Line: 427
            -- upvalues: setEggSelected (ref), u50 (copy), u51 (copy), u53 (copy)
            setEggSelected(u50.Egg, u51, u53);
        end);
        v52.Obj.Size = Size;
        v52.Image.Size = UDim2.new(0.9, 0, 0.9, 0);
        v52.Obj.Parent = EggsFrame;

        if not require(game.ReplicatedStorage.ItemPackages).PlayerHas(Cost, u5) then
            v52.Image.ImageTransparency = 0.5;
        end;

        u49 = u49 + 1;
    end;

    for _, v in ipairs(u4) do
        pushEggButton(v);
    end;

    u2:FindFirstChild("NoEggsMessage", true).Visible = u49 <= 0;
end;

function u1.HideGui() -- Line: 471
    -- upvalues: u2 (ref)
    if not u2 then
        return;
    end;

    u2:Destroy();
    u2 = nil;
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.EnablePlayerMovement();
    CameraTools.DisableBlur("StickerPrinter");
    local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);

    if GamepadUtil.UseGamepadUI() then
        GamepadUtil.EnableYMenuSelect();
        GamepadUtil.DisableCursor();
    end;

    game:GetService("ContextActionService"):UnbindAction("StickerPrinterGamepadClose");
end;

local u54 = nil;

function u1.InitListeners() -- Line: 501
    -- upvalues: u54 (ref), u3 (ref)
    if u54 then
        return;
    end;

    u54 = true;
    require(game.ReplicatedStorage.Events).ClientListen("StickerPrinterActivate", function(p55, p56, p57, p58) -- Line: 507
        -- upvalues: u3 (ref)
        u3 = nil;

        if p55 then
            require(game.ReplicatedStorage.Stickers.StickerPrinters.StickerPrinterAnimator).Animate(workspace.Toys:FindFirstChild("StickerPrinterModel", true), p56, p57, p58);
        end;
    end);
    require(game.ReplicatedStorage.Events).ClientListen("StickerPrinterOtherPlayerActivate", function(p59, p60, p61) -- Line: 516
        require(game.ReplicatedStorage.Stickers.StickerPrinters.StickerPrinterAnimator).Animate(workspace.Toys:FindFirstChild("StickerPrinterModel", true), p59, p60, p61);
    end);
end;

function u1.IsOffCooldown(p62) -- Line: 525
end;

return u1;