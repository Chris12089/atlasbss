-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;
local u3 = false;
local u4 = nil;
local u5 = nil;
local u6 = 0;
local u7 = 0;
local u8 = "";
local u9 = nil;
local u10 = nil;
local u11 = nil;
local u12 = nil;
local u13 = nil;
local u14 = nil;
local u15 = nil;
local u16 = nil;
local u17 = nil;
local u18 = nil;
local u19 = nil;
local u20 = { "rbxassetid://15706241520", "rbxassetid://15706127759", "rbxassetid://15706127608", "rbxassetid://15706127147", "rbxassetid://15706127904", "rbxassetid://15706127284", "rbxassetid://15706126992", "rbxassetid://15706127425" };

function u1.SetLightOn(p21) -- Line: 47
    -- upvalues: u14 (ref), u15 (ref)
    if p21 then
        u14.Transparency = 0;
        u15.Transparency = 1;

        return;
    end;

    u14.Transparency = 1;
    u15.Transparency = 0.5;
end;

function u1.LightIsOn() -- Line: 59
    -- upvalues: u14 (ref)
    return u14.Transparency == 0;
end;

function u1.IsAnimating() -- Line: 64
    -- upvalues: u4 (ref)
    return u4;
end;

function u1.ShowGui() -- Line: 70
    -- upvalues: u1 (copy), u3 (ref), u2 (ref), u9 (ref)
    u1.FetchModel();

    if u3 then
        return;
    end;

    if u2 then
        return;
    end;

    print("show gui");
    local v22 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v22 then
        return;
    end;

    local script_Parent = require(script.Parent);
    local StackData = script_Parent.GetStackData(v22);
    u1.InitListeners();
    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    local ScreenGui = ScreenInfo.GetScreenGui();
    u2 = script.StickerStackGui:Clone();
    ScreenInfo.ResizeGui(u2);
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.DisablePlayerMovement();
    CameraTools.EnableBlur("StickerStack", function() -- Line: 101
        -- upvalues: u1 (ref)
        u1.HideGui();
    end);
    u2.Parent = ScreenGui:FindFirstChild("MiscPopUpFrame", true);
    local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);

    if GamepadUtil.UseGamepadUI() then
        GamepadUtil.DisableYMenuSelect();
        GamepadUtil.EnableCursor(u2);
    end;

    if game:GetService("UserInputService").GamepadEnabled then
        game:GetService("ContextActionService"):BindAction("StickerStackGamepadClose", function(p23, p24, p25) -- Line: 120
            -- upvalues: u2 (ref), u1 (ref)
            if p24 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            if not u2 then
                return Enum.ContextActionResult.Pass;
            end;

            u1.HideGui();
        end, false, Enum.KeyCode.ButtonB);
    end;

    local function assignButton(p26, u27) -- Line: 129
        local u28 = false;
        p26.MouseButton1Click:Connect(function() -- Line: 131
            -- upvalues: u28 (ref), u27 (copy)
            if u28 then
                return;
            end;

            u28 = true;
            u27();
            task.wait(0.1);
            u28 = false;
        end);
    end;

    local CloseButton = u2:FindFirstChild("CloseButton", true);
    local HideGui = u1.HideGui;
    local u29 = false;
    CloseButton.MouseButton1Click:Connect(function() -- Line: 131
        -- upvalues: u29 (ref), HideGui (copy)
        if u29 then
            return;
        end;

        u29 = true;
        HideGui();
        task.wait(0.1);
        u29 = false;
    end);

    local function activateMachine(p30) -- Line: 144
        -- upvalues: u1 (ref), u3 (ref), u9 (ref)
        u1.HideGui();
        u3 = true;
        u1.ResetModel();
        local ClockTextLabel = u9:FindFirstChild("ClockTextLabel", true);
        ClockTextLabel.Text = "    LOADING   ";
        ClockTextLabel.Visible = true;
        u1.PreloadImages();
        task.wait(0.25);
        require(game.ReplicatedStorage.Events).ClientCall("StickerStackActivate", p30);
    end;

    local ButtonTicketBoost = u2:FindFirstChild("ButtonTicketBoost", true);

    if v22.Eggs.Ticket and v22.Eggs.Ticket >= 25 then
        local function u31() -- Line: 162
            -- upvalues: activateMachine (copy)
            if not require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Spend 25 Tickets to activate the Sticker Stack boost?") then
                return;
            end;

            activateMachine("Tickets");
        end;

        local u32 = false;
        ButtonTicketBoost.ButtonTop.MouseButton1Click:Connect(function() -- Line: 131
            -- upvalues: u32 (ref), u31 (copy)
            if u32 then
                return;
            end;

            u32 = true;
            u31();
            task.wait(0.1);
            u32 = false;
        end);
    else
        ButtonTicketBoost.ButtonTop.AutoButtonColor = false;
        ButtonTicketBoost.ButtonTop.BackgroundTransparency = 0.75;
    end;

    local v33, v34 = script_Parent.CreateModifierHeap(StackData);
    local TimeString = require(game.ReplicatedStorage.TimeString);
    local v35 = ("<b>Stack Boost (x" .. tostring(#StackData.IDs) .. ") (" .. TimeString(v34) .. ")</b>\n") .. v33:GetDesc();
    local BuffTextLabel = u2:FindFirstChild("BuffTextLabel", true);
    BuffTextLabel.Text = v35;
    local TextSize = game:GetService("TextService"):GetTextSize(v35, BuffTextLabel.TextSize, Enum.Font.LuckiestGuy, Vector2.new(BuffTextLabel.AbsoluteSize.X, 1000));
    BuffTextLabel.Size = UDim2.new(0, TextSize.X, 0, TextSize.Y + 12 * ScreenInfo.GetTileScale());
    BuffTextLabel.AnchorPoint = Vector2.new(0.5, 0);
    BuffTextLabel.Position = UDim2.new(0.5, 0, 0, BuffTextLabel.Position.Y.Offset);
    BuffTextLabel.Parent.CanvasSize = BuffTextLabel.Size;
    local DonatableStickerFiles = script_Parent.GetDonatableStickerFiles(v22);
    local InventoryScrollingFrame = u2:FindFirstChild("InventoryScrollingFrame", true);
    local NoStickersMessageLabel = u2:FindFirstChild("NoStickersMessageLabel", true);

    if #DonatableStickerFiles <= 0 then
        NoStickersMessageLabel.Visible = true;

        return;
    end;

    local new = require(game.ReplicatedStorage.Gui.GuiGrid).new;
    local v36 = {
        Stride = 1.1,
        NumCols = 4,
        SimpleSlots = true,
        TileSize = Vector2.new(60, 60)
    };
    local math_ceil_ret = math.ceil(#DonatableStickerFiles / 4);
    v36.NumRows = math.max(math_ceil_ret, 4);
    local v37 = new(v36);
    v37.Obj.Parent = InventoryScrollingFrame;
    NoStickersMessageLabel.Visible = false;
    InventoryScrollingFrame.CanvasSize = v37.Obj.Size;
    local StickerTile = require(game.ReplicatedStorage.Gui.StickerTile);

    for _, v in ipairs(DonatableStickerFiles) do
        local TypeDef = v:GetTypeDef();
        local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
        local u38 = TypeDef.StackReward or {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        };
        local Type = u38.Type;
        local v39 = require(game.ReplicatedStorage.EggTypes).Get(Type);

        if not v39 then
            print("NO EGG TYPE ", Type);
        end;

        local v40 = StickerTile.new();
        v40:SetStickerFile(v);
        v40:DoOnPress(function() -- Line: 257
            -- upvalues: ItemPackages (copy), u38 (copy), TypeDef (copy), v (copy), activateMachine (copy)
            local v41 = ItemPackages.NumericDescription(u38);
            local v42 = TypeDef.StackBuffDesc or "error";
            local QuestionBox = require(game.ReplicatedStorage.Gui.QuestionBox);
            local v43 = "Add \"" .. v:GetDisplayName() .. "\" to the Stack?\nRewards: " .. v41 .. "\nStack Boost: " .. v42 .. ".";

            if not QuestionBox.Ask(v43, true) then
                return;
            end;

            local v44 = "The " .. v:GetDisplayName() .. " will be permanently removed from your inventory. Continue?";

            if not QuestionBox.Ask(v44, true) then
                return;
            end;

            if v:GetCosmeticType() ~= "Sticker" then
                local v45 = "⚠️ You are about to donate a " .. v:GetCosmeticType() .. " to the Sticker Stack. Continue? ⚠️";

                if not QuestionBox.Ask(v45, true) then
                    return;
                end;

                if not QuestionBox.Ask("⚠️ Are you ABSOLUTELY sure you want to donate this? ⚠️", true) then
                    return;
                end;

                if not QuestionBox.Ask("⚠️ You aren\'t just clicking too fast, right? ⚠️", true) then
                    return;
                end;

                local v46 = "⚠️ Ok. Last chance... Donate the " .. v:GetDisplayName() .. "? ⚠️";

                if not QuestionBox.Ask(v46, true) then
                    return;
                end;
            end;

            activateMachine(v);
        end);
        v40:GrowOnHover();
        v37:AddTile(v40);
        local DisplayName = v:GetDisplayName();
        local v47 = v39.DisplayName .. " x" .. tostring(u38.Amount);
        local v48 = DisplayName .. "\nStack Boost: " .. TypeDef.StackBuffDesc .. "\nStack Reward: " .. v47;
        local u49 = require(game.ReplicatedStorage.Gui.MouseoverBox).Register(v40.Obj, v48);
        local u50 = nil;
        u50 = v40.Obj.Destroying:Connect(function() -- Line: 314
            -- upvalues: u50 (ref), u49 (copy)
            if not u50 then
                return;
            end;

            u50:Disconnect();

            for _, v2 in u49 do
                v2:Disconnect();
            end;
        end);
    end;
end;

function u1.HideGui() -- Line: 337
    -- upvalues: u2 (ref)
    if not u2 then
        return;
    end;

    local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);

    if GamepadUtil.UseGamepadUI() then
        GamepadUtil.EnableYMenuSelect();
        GamepadUtil.DisableCursor();
    end;

    game:GetService("ContextActionService"):UnbindAction("StickerStackGamepadClose");
    print("hide gui");
    u2:Destroy();
    u2 = nil;
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.EnablePlayerMovement();
    CameraTools.DisableBlur("StickerStack");
end;

function u1.ToggleGui() -- Line: 362
    -- upvalues: u1 (copy), u2 (ref)
    u1.FetchModel();

    if u2 then
        u1.HideGui();

        return;
    end;

    u1.ShowGui();
end;

local u51 = nil;

function u1.InitListeners() -- Line: 376
    -- upvalues: u51 (ref), u1 (copy), u3 (ref)
    if u51 then
        return;
    end;

    u51 = true;
    u1.FetchModel();
    require(game.ReplicatedStorage.Events).ClientListen("StickerStackActivate", function(p52, p53) -- Line: 387
        -- upvalues: u3 (ref), u1 (ref)
        print("server called StickerStackActivate", p52);
        u3 = nil;

        if p52 then
            if p53 then
                require(game.ReplicatedStorage.GetLocalPlayerStats)().Stickers.Stack = p53;
            end;

            u1.Animate();
        end;
    end);
end;

function u1.StackCountToAnimTime(p54) -- Line: 407
    return require(script.Parent).StackCountToAnimTime(p54);
end;

local u55 = 0;

function u1.ResetModel(p56) -- Line: 421
    -- upvalues: u1 (copy), u9 (ref), u12 (ref), u13 (ref), u8 (ref), u10 (ref), u7 (ref), u6 (ref)
    u1.FetchModel();
    u1.SetLightOn(false);
    local TopStickerDecal = u9:FindFirstChild("TopStickerDecal", true);
    u12.Visible = false;
    TopStickerDecal.Transparency = 1;
    u13.Text = u8;
    TopStickerDecal.Transparency = 1;

    if p56 then
        u10.Position = Vector3.new(u10.Position.X, u7, u10.Position.Z);
        u10.Size = Vector3.new(u10.Size.X, u6, u10.Size.Z);

        return;
    end;

    local Y = u10.Position.Y;
    local Y2 = u10.Size.Y;
    local u57 = u7 - Y;
    local u58 = u6 - Y2;
    require(game.ReplicatedStorage.NumberTween);
    require(game.ReplicatedStorage.NumberTween).new({
        Start = 0,
        Goal = 1,
        Dur = 0.2,
        EasingStyle = Enum.EasingStyle.Quad,
        EasingDir = Enum.EasingDirection.In,

        OnUpdate = function(p59) -- Line: 470, Name: OnUpdate
            -- upvalues: u10 (ref), Y (copy), u57 (copy), Y2 (copy), u58 (copy)
            u10.Position = Vector3.new(u10.Position.X, Y + u57 * p59, u10.Position.Z);
            u10.Size = Vector3.new(u10.Size.X, Y2 + u58 * p59, u10.Size.Z);
        end
    }):Play();
end;

function u1.FetchModel() -- Line: 489
    -- upvalues: u9 (ref), u10 (ref), u11 (ref), u13 (ref), u12 (ref), u18 (ref), u14 (ref), u15 (ref), u16 (ref), u17 (ref), u5 (ref), u19 (ref), u6 (ref), u7 (ref), u8 (ref)
    if u9 then
        return u9;
    end;

    u9 = workspace.Toys["Sticker Stack"].StackModel;
    u10 = u9:FindFirstChild("StackPart", true);
    u11 = u9:FindFirstChild("PopUpGui", true);
    u13 = u9:FindFirstChild("BuffTextLabel", true);
    u12 = u9:FindFirstChild("ClockTextLabel", true);
    u18 = u9:FindFirstChild("Clock", true);
    u14 = u9:FindFirstChild("LightBallOn", true);
    u15 = u9:FindFirstChild("LightBallOff", true);
    u16 = u9:FindFirstChild("Sign", true);
    u17 = u16.CFrame;
    require(game.ReplicatedStorage.RainbowPartAnimator).AddPart(u14);
    u5 = script.Icon:Clone();
    u19 = { u9:FindFirstChild("SoundAttach1", true).WorldPosition, u9:FindFirstChild("SoundAttach2", true).WorldPosition };
    u5.Parent = script;
    u5.Visible = true;
    u6 = u10.Size.Y;
    u7 = u10.Position.Y;
    u8 = u13.Text;
    require(game.ReplicatedStorage.MusicPlayer).AddSoundDampener(u18, 110, 1.8);
end;

function u1.StickerCountToStackHeight(p60) -- Line: 534
    -- upvalues: u6 (ref)
    local v61 = u6;

    for i = 1, p60 do
        local math_clamp_ret = math.clamp((i - 1) / 250, 0, 1);
        v61 = v61 + (0.15 - math_clamp_ret * math_clamp_ret * 0.09999999999999999);
        local _ = i;
    end;

    return v61;
end;

function u1.InitModel() -- Line: 545
    -- upvalues: u1 (copy), u10 (ref), u6 (ref), u7 (ref), u13 (ref)
    u1.FetchModel();
    local v62 = require(game.ReplicatedStorage.GetLocalPlayerStats)();
    local ModsBySource = require(game.ReplicatedStorage.StatModifiers).GetModsBySource(v62, "Sticker Stack");

    if not ModsBySource or #ModsBySource <= 0 then
        u1.ResetModel();

        return;
    end;

    u1.SetLightOn(true);
    local v63 = ModsBySource[1];
    local Start = v63.Start;
    local _ = v63.VisualCombo;
    local v64 = v63.Dur - (require(game.ReplicatedStorage.OsTime)() - Start);

    if v64 <= 0 then
        return;
    end;

    local StackModifiers = u1.GetStackModifiers();

    if not StackModifiers then
        return;
    end;

    local v65 = #StackModifiers;
    local math_clamp_ret = math.clamp((v65 - 1) / 250, 0, 1);
    local _ = 0.15 - math_clamp_ret * math_clamp_ret * 0.09999999999999999;
    local Z = u10.Size.Z;
    local X = u10.Size.X;
    local Z2 = u10.Position.Z;
    local X2 = u10.Position.X;

    local function setStackHeight(p66) -- Line: 602
        -- upvalues: u6 (ref), u10 (ref), X (copy), Z (copy), X2 (copy), u7 (ref), Z2 (copy)
        u10.Size = Vector3.new(X, p66, Z);
        u10.Position = Vector3.new(X2, (p66 - u6) * 0.5 + u7, Z2);
    end;

    local v67 = u1.StickerCountToStackHeight(#StackModifiers);
    u10.Size = Vector3.new(X, v67, Z);
    u10.Position = Vector3.new(X2, (v67 - u6) * 0.5 + u7, Z2);
    local v68 = require(game.ReplicatedStorage.StatModHeap).new({});
    v68:Add(require(script.Parent).BOOST_MODS_BASE);

    for _, v in ipairs(StackModifiers) do
        for _, v2 in ipairs(v.Mods) do
            v68:Add(v2);
        end;
    end;

    u13.Text = ("<b>Stack Boost (x" .. tostring(v65) .. ")</b>\n") .. v68:GetDesc();
    u13.Visible = true;
    u1.AnimateCountdown(v64);
end;

function u1.AnimateCountdown(u69, u70) -- Line: 638
    -- upvalues: u4 (ref), u55 (ref), u1 (copy), u12 (ref), u17 (ref), u16 (ref)
    u4 = true;

    if not u70 then
        u55 = u55 + 1;
        u70 = u55;
    end;

    u1.SetLightOn(true);
    local TimeString = require(game.ReplicatedStorage.TimeString);
    u12.Text = TimeString(u69);
    u12.Visible = true;
    require(game.ReplicatedStorage.NumberTween).new({
        Start = 0,
        Goal = u69 * 0.1,
        Dur = u69,
        EasingStyle = Enum.EasingStyle.Quad,
        EasingDir = Enum.EasingDirection.Out,

        OnUpdate = function(p71) -- Line: 663, Name: OnUpdate
            -- upvalues: u17 (ref), u16 (ref)
            u16.CFrame = u17 * CFrame.Angles(0, 0, -(p71 % 1 * 2 * 3.141592653589793));
        end
    }):Play();
    task.spawn(function() -- Line: 674
        -- upvalues: u70 (ref), u55 (ref), u69 (ref), u12 (ref), TimeString (copy), u1 (ref), u4 (ref)
        while task.wait(1) do
            if u70 ~= u55 then
                return;
            end;

            u69 = u69 - 1;

            if u69 <= 0 then
                break;
            end;

            u12.Text = TimeString(u69);
        end;

        u1.ResetModel();
        u4 = false;
    end);
end;

function u1.GetStackModifiers() -- Line: 699
    local v72 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v72 then
        return nil;
    end;

    local IDs = require(game.ReplicatedStorage.StickerStack).GetStackData(v72).IDs;
    local StickerTypes = require(game.ReplicatedStorage.Stickers.StickerTypes);
    local v73 = {};
    local v74 = {};

    for _, v in ipairs(IDs) do
        local ByID = StickerTypes.GetByID(v);

        if ByID then
            if ByID.StackBuffs then
                local v75 = {
                    Name = ByID.Name,
                    Image = ByID.Image,
                    Desc = ByID.StackBuffDesc,
                    Sort = math.random(),
                    Mods = ByID.StackBuffs
                };
                table.insert(v73, ByID.Image);
                table.insert(v74, v75);
            end;
        else
            print("no sticker id ", v);
        end;
    end;

    return v74, v73;
end;

function u1.PreloadImages() -- Line: 754
    -- upvalues: u1 (copy), u20 (copy)
    local _, v76 = u1.GetStackModifiers();
    local ContentProvider = game:GetService("ContentProvider");
    ContentProvider:PreloadAsync(v76);
    ContentProvider:PreloadAsync(u20);
end;

function u1.Animate() -- Line: 762
    -- upvalues: u1 (copy), u55 (ref), u4 (ref), u12 (ref), u6 (ref), u10 (ref), u7 (ref), u13 (ref), u5 (ref), u9 (ref), u20 (copy), u11 (ref), u19 (ref)
    u1.SetLightOn(false);
    u1.FetchModel();
    u55 = u55 + 1;
    local u77 = u55;
    print("ANIMATE ", u77);
    u4 = true;
    local v78 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v78 then
        return;
    end;

    local _ = v78.Stickers.Stack;
    local _ = require(game.ReplicatedStorage.StickerStack).GetStackData(v78).IDs;
    local StackModifiers, _ = u1.GetStackModifiers();
    local u79 = #StackModifiers;
    local u80 = u1.StackCountToAnimTime(u79);
    print("animTime", u80);
    local v81 = (u80 - 1.5) / u79;

    for i, v in ipairs(StackModifiers) do
        v.AnimTime = (i - 1) * v81;
    end;

    u12.Visible = true;
    u1.FetchModel();
    local script_Parent = require(script.Parent);
    local u82 = u6;
    local Z = u10.Size.Z;
    local X = u10.Size.X;
    local Z2 = u10.Position.Z;
    local X2 = u10.Position.X;

    local function _(p83) -- Line: 877
        -- upvalues: u82 (ref), u6 (ref), u10 (ref), X (copy), Z (copy), X2 (copy), u7 (ref), Z2 (copy)
        u82 = p83;
        u10.Size = Vector3.new(X, p83, Z);
        u10.Position = Vector3.new(X2, (p83 - u6) * 0.5 + u7, Z2);
    end;

    local v84 = u82;
    u82 = v84;
    u10.Size = Vector3.new(X, v84, Z);
    u10.Position = Vector3.new(X2, (v84 - u6) * 0.5 + u7, Z2);
    local BOOST_DUR_BASE = script_Parent.BOOST_DUR_BASE;
    local BOOST_DUR_PER_STICKER = script_Parent.BOOST_DUR_PER_STICKER;
    local BOOST_DUR_MAX = script_Parent.BOOST_DUR_MAX;
    local NumberTween = require(game.ReplicatedStorage.NumberTween);
    local math_min_ret = math.min(script_Parent.BOOST_DUR_BASE + script_Parent.BOOST_DUR_PER_STICKER * u79, BOOST_DUR_MAX);
    local TimeString = require(game.ReplicatedStorage.TimeString);
    u12.Text = TimeString(BOOST_DUR_BASE);
    local u85 = require(game.ReplicatedStorage.StatModHeap).new({});
    u85:Add(script_Parent.BOOST_MODS_BASE);
    local u86 = 1;

    local function updateTxt() -- Line: 912
        -- upvalues: u12 (ref), TimeString (copy), BOOST_DUR_BASE (ref), u86 (ref), u85 (copy), u13 (ref)
        u12.Text = TimeString(BOOST_DUR_BASE);
        u13.Text = ("<b>Stack Boost (x" .. tostring(u86 - 1) .. ")</b>\n") .. u85:GetDesc();
    end;

    local function incStackCount() -- Line: 926
        -- upvalues: u86 (ref), u82 (ref), u6 (ref), u10 (ref), X (copy), Z (copy), X2 (copy), u7 (ref), Z2 (copy), BOOST_DUR_BASE (ref), BOOST_DUR_PER_STICKER (copy), BOOST_DUR_MAX (copy), u12 (ref), TimeString (copy), u85 (copy), u13 (ref)
        local math_clamp_ret = math.clamp((u86 - 1) / 250, 0, 1);
        u86 = u86 + 1;
        local v87 = u82 + (0.15 - math_clamp_ret * math_clamp_ret * 0.09999999999999999);
        u82 = v87;
        u10.Size = Vector3.new(X, v87, Z);
        u10.Position = Vector3.new(X2, (v87 - u6) * 0.5 + u7, Z2);
        BOOST_DUR_BASE = BOOST_DUR_BASE + BOOST_DUR_PER_STICKER;
        BOOST_DUR_BASE = math.min(BOOST_DUR_BASE, BOOST_DUR_MAX);
        u12.Text = TimeString(BOOST_DUR_BASE);
        u13.Text = ("<b>Stack Boost (x" .. tostring(u86 - 1) .. ")</b>\n") .. u85:GetDesc();
    end;

    u12.Text = TimeString(BOOST_DUR_BASE);
    u13.Text = ("<b>Stack Boost (x" .. tostring(u86 - 1) .. ")</b>\n") .. u85:GetDesc();
    local math_clamp_ret = math.clamp(u79 / 50, 0, 1);
    local u88 = math_clamp_ret * 0.16666665 + 0.16666665;
    local u89 = math_clamp_ret * 0.25 + 0.25;
    local UDim2_new_ret = UDim2.new(0, 0, 0, 0);
    local Size = u5.Size;
    local TopStickerDecal = u9:FindFirstChild("TopStickerDecal", true);
    TopStickerDecal.Transparency = 1;
    local SoundTools = require(game.ReplicatedStorage.SoundTools);
    local u90 = {};
    local u91 = 0;

    for i, v in ipairs(u20) do
        local v92 = script.Sound:Clone();
        v92.SoundId = v;
        v92.Volume = 3;
        u90[i] = v92;
    end;

    local function pushPopUp(u93, p94) -- Line: 979
        -- upvalues: u5 (ref), u88 (copy), u89 (copy), u11 (ref), u91 (ref), u20 (ref), u19 (ref), SoundTools (copy), u90 (copy), NumberTween (copy), Size (copy), UDim2_new_ret (copy), u85 (copy), u86 (ref), u82 (ref), u6 (ref), u10 (ref), X (copy), Z (copy), X2 (copy), u7 (ref), Z2 (copy), BOOST_DUR_BASE (ref), BOOST_DUR_PER_STICKER (copy), BOOST_DUR_MAX (copy), u12 (ref), TimeString (copy), u13 (ref), TopStickerDecal (copy)
        task.wait(u93.AnimTime);
        local u95 = u5:Clone();
        u95.Rotation = -8 + math.random() * 16;
        local math_random_ret = math.random();
        local v96;

        if p94 % 2 == 1 then
            v96 = 0.3333333 - math_random_ret * u88;
        else
            v96 = 0.666666 + math_random_ret * u88;
        end;

        local v97 = 1 - u89 * math.random();
        u95.TextLabel.Text = u93.Desc;
        u95.Position = UDim2.new(v96, 0, v97, 0);
        local ImageLabel = u95.ImageLabel;
        ImageLabel.Image = u93.Image;
        ImageLabel.Size = UDim2.new(0, 0, 0, 0);
        u95.Parent = u11.Frame;
        local v98 = u19[u91 % #u19 + 1];
        local Play = SoundTools.Play;
        local v99 = u90[u91 % #u20 + 1]:Clone();
        local v100 = 15 - math.random() * 30;
        Play(v99, v98 + Vector3.new(0, v100), 10, true, nil);
        u91 = u91 + 1;
        local UDim2_new_ret2 = UDim2.new(0.5, 0, 0.8, 0);
        NumberTween.new({
            Dur = 1,
            EasingStyle = Enum.EasingStyle.Elastic,

            OnUpdate = function(p101) -- Line: 1039, Name: OnUpdate
                -- upvalues: u95 (copy), ImageLabel (copy)
                if not u95.Parent then
                    return;
                end;

                ImageLabel.Size = UDim2.new(p101, 0, p101, 0);
            end,

            OnComplete = function() -- Line: 1045, Name: OnComplete
                -- upvalues: NumberTween (ref), u95 (copy), Size (ref), UDim2_new_ret (ref), UDim2_new_ret2 (copy), u85 (ref), u93 (copy), u86 (ref), u82 (ref), u6 (ref), u10 (ref), X (ref), Z (ref), X2 (ref), u7 (ref), Z2 (ref), BOOST_DUR_BASE (ref), BOOST_DUR_PER_STICKER (ref), BOOST_DUR_MAX (ref), u12 (ref), TimeString (ref), u13 (ref), TopStickerDecal (ref)
                task.wait(0.2);
                NumberTween.new({
                    Dur = 0.2,
                    EasingStyle = Enum.EasingStyle.Quad,

                    OnUpdate = function(p102) -- Line: 1052, Name: OnUpdate
                        -- upvalues: u95 (ref), Size (ref), UDim2_new_ret (ref), UDim2_new_ret2 (ref)
                        local _ = 1 - p102;
                        u95.Size = Size:Lerp(UDim2_new_ret, p102);
                        u95.Position = u95.Position:Lerp(UDim2_new_ret2, p102);
                    end,

                    OnComplete = function() -- Line: 1057, Name: OnComplete
                        -- upvalues: u85 (ref), u93 (ref), u86 (ref), u82 (ref), u6 (ref), u10 (ref), X (ref), Z (ref), X2 (ref), u7 (ref), Z2 (ref), BOOST_DUR_BASE (ref), BOOST_DUR_PER_STICKER (ref), BOOST_DUR_MAX (ref), u12 (ref), TimeString (ref), u13 (ref), TopStickerDecal (ref), u95 (ref)
                        u85:Add(u93.Mods);
                        local math_clamp_ret2 = math.clamp((u86 - 1) / 250, 0, 1);
                        u86 = u86 + 1;
                        local v103 = u82 + (0.15 - math_clamp_ret2 * math_clamp_ret2 * 0.09999999999999999);
                        u82 = v103;
                        u10.Size = Vector3.new(X, v103, Z);
                        u10.Position = Vector3.new(X2, (v103 - u6) * 0.5 + u7, Z2);
                        BOOST_DUR_BASE = BOOST_DUR_BASE + BOOST_DUR_PER_STICKER;
                        BOOST_DUR_BASE = math.min(BOOST_DUR_BASE, BOOST_DUR_MAX);
                        u12.Text = TimeString(BOOST_DUR_BASE);
                        u13.Text = ("<b>Stack Boost (x" .. tostring(u86 - 1) .. ")</b>\n") .. u85:GetDesc();
                        TopStickerDecal.Texture = u93.Image;
                        TopStickerDecal.Transparency = 0;
                        u95:Destroy();
                    end
                }):Play();
            end
        }):Play();
    end;

    u11.Frame.Visible = true;
    task.spawn(function() -- Line: 1077
        -- upvalues: u79 (copy), pushPopUp (copy), StackModifiers (copy), u80 (copy), TopStickerDecal (copy), u1 (ref), math_min_ret (ref), u77 (copy)
        task.wait();

        for i = 1, u79 do
            task.spawn(function() -- Line: 1084
                -- upvalues: pushPopUp (ref), StackModifiers (ref), i (copy)
                task.wait();
                pushPopUp(StackModifiers[i], i);
            end);
            local _ = i;
        end;

        task.wait(u80);
        local v104 = StackModifiers[#StackModifiers];

        if v104 then
            TopStickerDecal.Texture = v104.Image;
        end;

        u1.AnimateCountdown(math_min_ret, u77);
    end);
end;

return u1;