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

            local v45;

            if TypeDef.HiveSkinType == nil then
                v45 = false;
            else
                v45 = string.sub(TypeDef.HiveSkinType, 1, 5) == "Basic";
            end;

            if v:GetCosmeticType() ~= "Sticker" and not v45 then
                local v46 = "⚠️ You are about to donate a " .. v:GetCosmeticType() .. " to the Sticker Stack. Continue? ⚠️";

                if not QuestionBox.Ask(v46, true) then
                    return;
                end;

                if not QuestionBox.Ask("⚠️ Are you ABSOLUTELY sure you want to donate this? ⚠️", true) then
                    return;
                end;

                if not QuestionBox.Ask("⚠️ You aren\'t just clicking too fast, right? ⚠️", true) then
                    return;
                end;

                local v47 = "⚠️ Ok. Last chance... Donate the " .. v:GetDisplayName() .. "? ⚠️";

                if not QuestionBox.Ask(v47, true) then
                    return;
                end;
            end;

            activateMachine(v);
        end);
        v40:GrowOnHover();
        v37:AddTile(v40);
        local DisplayName = v:GetDisplayName();
        local v48 = v39.DisplayName .. " x" .. tostring(u38.Amount);
        local v49 = DisplayName .. "\nStack Boost: " .. TypeDef.StackBuffDesc .. "\nStack Reward: " .. v48;
        local u50 = require(game.ReplicatedStorage.Gui.MouseoverBox).Register(v40.Obj, v49);
        local u51 = nil;
        u51 = v40.Obj.Destroying:Connect(function() -- Line: 317
            -- upvalues: u51 (ref), u50 (copy)
            if not u51 then
                return;
            end;

            u51:Disconnect();

            for _, v2 in u50 do
                v2:Disconnect();
            end;
        end);
    end;
end;

function u1.HideGui() -- Line: 340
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

function u1.ToggleGui() -- Line: 365
    -- upvalues: u1 (copy), u2 (ref)
    u1.FetchModel();

    if u2 then
        u1.HideGui();

        return;
    end;

    u1.ShowGui();
end;

local u52 = nil;

function u1.InitListeners() -- Line: 379
    -- upvalues: u52 (ref), u1 (copy), u3 (ref)
    if u52 then
        return;
    end;

    u52 = true;
    u1.FetchModel();
    require(game.ReplicatedStorage.Events).ClientListen("StickerStackActivate", function(p53, p54) -- Line: 390
        -- upvalues: u3 (ref), u1 (ref)
        print("server called StickerStackActivate", p53);
        u3 = nil;

        if p53 then
            if p54 then
                require(game.ReplicatedStorage.GetLocalPlayerStats)().Stickers.Stack = p54;
            end;

            u1.Animate();
        end;
    end);
end;

function u1.StackCountToAnimTime(p55) -- Line: 410
    return require(script.Parent).StackCountToAnimTime(p55);
end;

local u56 = 0;

function u1.ResetModel(p57) -- Line: 424
    -- upvalues: u1 (copy), u9 (ref), u12 (ref), u13 (ref), u8 (ref), u10 (ref), u7 (ref), u6 (ref)
    u1.FetchModel();
    u1.SetLightOn(false);
    local TopStickerDecal = u9:FindFirstChild("TopStickerDecal", true);
    u12.Visible = false;
    TopStickerDecal.Transparency = 1;
    u13.Text = u8;
    TopStickerDecal.Transparency = 1;

    if p57 then
        u10.Position = Vector3.new(u10.Position.X, u7, u10.Position.Z);
        u10.Size = Vector3.new(u10.Size.X, u6, u10.Size.Z);

        return;
    end;

    local Y = u10.Position.Y;
    local Y2 = u10.Size.Y;
    local u58 = u7 - Y;
    local u59 = u6 - Y2;
    require(game.ReplicatedStorage.NumberTween);
    require(game.ReplicatedStorage.NumberTween).new({
        Start = 0,
        Goal = 1,
        Dur = 0.2,
        EasingStyle = Enum.EasingStyle.Quad,
        EasingDir = Enum.EasingDirection.In,

        OnUpdate = function(p60) -- Line: 473, Name: OnUpdate
            -- upvalues: u10 (ref), Y (copy), u58 (copy), Y2 (copy), u59 (copy)
            u10.Position = Vector3.new(u10.Position.X, Y + u58 * p60, u10.Position.Z);
            u10.Size = Vector3.new(u10.Size.X, Y2 + u59 * p60, u10.Size.Z);
        end
    }):Play();
end;

function u1.FetchModel() -- Line: 492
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

function u1.StickerCountToStackHeight(p61) -- Line: 537
    -- upvalues: u6 (ref)
    local v62 = u6;

    for i = 1, p61 do
        local math_clamp_ret = math.clamp((i - 1) / 250, 0, 1);
        v62 = v62 + (0.15 - math_clamp_ret * math_clamp_ret * 0.09999999999999999);
        local _ = i;
    end;

    return v62;
end;

function u1.InitModel() -- Line: 548
    -- upvalues: u1 (copy), u10 (ref), u6 (ref), u7 (ref), u13 (ref)
    u1.FetchModel();
    local v63 = require(game.ReplicatedStorage.GetLocalPlayerStats)();
    local ModsBySource = require(game.ReplicatedStorage.StatModifiers).GetModsBySource(v63, "Sticker Stack");

    if not ModsBySource or #ModsBySource <= 0 then
        u1.ResetModel();

        return;
    end;

    u1.SetLightOn(true);
    local v64 = ModsBySource[1];
    local Start = v64.Start;
    local _ = v64.VisualCombo;
    local v65 = v64.Dur - (require(game.ReplicatedStorage.OsTime)() - Start);

    if v65 <= 0 then
        return;
    end;

    local StackModifiers = u1.GetStackModifiers();

    if not StackModifiers then
        return;
    end;

    local v66 = #StackModifiers;
    local math_clamp_ret = math.clamp((v66 - 1) / 250, 0, 1);
    local _ = 0.15 - math_clamp_ret * math_clamp_ret * 0.09999999999999999;
    local Z = u10.Size.Z;
    local X = u10.Size.X;
    local Z2 = u10.Position.Z;
    local X2 = u10.Position.X;

    local function setStackHeight(p67) -- Line: 605
        -- upvalues: u6 (ref), u10 (ref), X (copy), Z (copy), X2 (copy), u7 (ref), Z2 (copy)
        u10.Size = Vector3.new(X, p67, Z);
        u10.Position = Vector3.new(X2, (p67 - u6) * 0.5 + u7, Z2);
    end;

    local v68 = u1.StickerCountToStackHeight(#StackModifiers);
    u10.Size = Vector3.new(X, v68, Z);
    u10.Position = Vector3.new(X2, (v68 - u6) * 0.5 + u7, Z2);
    local v69 = require(game.ReplicatedStorage.StatModHeap).new({});
    v69:Add(require(script.Parent).BOOST_MODS_BASE);

    for _, v in ipairs(StackModifiers) do
        for _, v2 in ipairs(v.Mods) do
            v69:Add(v2);
        end;
    end;

    u13.Text = ("<b>Stack Boost (x" .. tostring(v66) .. ")</b>\n") .. v69:GetDesc();
    u13.Visible = true;
    u1.AnimateCountdown(v65);
end;

function u1.AnimateCountdown(u70, u71) -- Line: 641
    -- upvalues: u4 (ref), u56 (ref), u1 (copy), u12 (ref), u17 (ref), u16 (ref)
    u4 = true;

    if not u71 then
        u56 = u56 + 1;
        u71 = u56;
    end;

    u1.SetLightOn(true);
    local TimeString = require(game.ReplicatedStorage.TimeString);
    u12.Text = TimeString(u70);
    u12.Visible = true;
    require(game.ReplicatedStorage.NumberTween).new({
        Start = 0,
        Goal = u70 * 0.1,
        Dur = u70,
        EasingStyle = Enum.EasingStyle.Quad,
        EasingDir = Enum.EasingDirection.Out,

        OnUpdate = function(p72) -- Line: 666, Name: OnUpdate
            -- upvalues: u17 (ref), u16 (ref)
            u16.CFrame = u17 * CFrame.Angles(0, 0, -(p72 % 1 * 2 * 3.141592653589793));
        end
    }):Play();
    task.spawn(function() -- Line: 677
        -- upvalues: u71 (ref), u56 (ref), u70 (ref), u12 (ref), TimeString (copy), u1 (ref), u4 (ref)
        while task.wait(1) do
            if u71 ~= u56 then
                return;
            end;

            u70 = u70 - 1;

            if u70 <= 0 then
                break;
            end;

            u12.Text = TimeString(u70);
        end;

        u1.ResetModel();
        u4 = false;
    end);
end;

function u1.GetStackModifiers() -- Line: 702
    local v73 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v73 then
        return nil;
    end;

    local IDs = require(game.ReplicatedStorage.StickerStack).GetStackData(v73).IDs;
    local StickerTypes = require(game.ReplicatedStorage.Stickers.StickerTypes);
    local v74 = {};
    local v75 = {};

    for _, v in ipairs(IDs) do
        local ByID = StickerTypes.GetByID(v);

        if ByID then
            if ByID.StackBuffs then
                local v76 = {
                    Name = ByID.Name,
                    Image = ByID.Image,
                    Desc = ByID.StackBuffDesc,
                    Sort = math.random(),
                    Mods = ByID.StackBuffs
                };
                table.insert(v74, ByID.Image);
                table.insert(v75, v76);
            end;
        else
            print("no sticker id ", v);
        end;
    end;

    return v75, v74;
end;

function u1.PreloadImages() -- Line: 757
    -- upvalues: u1 (copy), u20 (copy)
    local _, v77 = u1.GetStackModifiers();
    local ContentProvider = game:GetService("ContentProvider");
    ContentProvider:PreloadAsync(v77);
    ContentProvider:PreloadAsync(u20);
end;

function u1.Animate() -- Line: 765
    -- upvalues: u1 (copy), u56 (ref), u4 (ref), u12 (ref), u6 (ref), u10 (ref), u7 (ref), u13 (ref), u5 (ref), u9 (ref), u20 (copy), u11 (ref), u19 (ref)
    u1.SetLightOn(false);
    u1.FetchModel();
    u56 = u56 + 1;
    local u78 = u56;
    print("ANIMATE ", u78);
    u4 = true;
    local v79 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v79 then
        return;
    end;

    local _ = v79.Stickers.Stack;
    local _ = require(game.ReplicatedStorage.StickerStack).GetStackData(v79).IDs;
    local StackModifiers, _ = u1.GetStackModifiers();
    local u80 = #StackModifiers;
    local u81 = u1.StackCountToAnimTime(u80);
    print("animTime", u81);
    local v82 = (u81 - 1.5) / u80;

    for i, v in ipairs(StackModifiers) do
        v.AnimTime = (i - 1) * v82;
    end;

    u12.Visible = true;
    u1.FetchModel();
    local script_Parent = require(script.Parent);
    local u83 = u6;
    local Z = u10.Size.Z;
    local X = u10.Size.X;
    local Z2 = u10.Position.Z;
    local X2 = u10.Position.X;

    local function _(p84) -- Line: 880
        -- upvalues: u83 (ref), u6 (ref), u10 (ref), X (copy), Z (copy), X2 (copy), u7 (ref), Z2 (copy)
        u83 = p84;
        u10.Size = Vector3.new(X, p84, Z);
        u10.Position = Vector3.new(X2, (p84 - u6) * 0.5 + u7, Z2);
    end;

    local v85 = u83;
    u83 = v85;
    u10.Size = Vector3.new(X, v85, Z);
    u10.Position = Vector3.new(X2, (v85 - u6) * 0.5 + u7, Z2);
    local BOOST_DUR_BASE = script_Parent.BOOST_DUR_BASE;
    local BOOST_DUR_PER_STICKER = script_Parent.BOOST_DUR_PER_STICKER;
    local BOOST_DUR_MAX = script_Parent.BOOST_DUR_MAX;
    local NumberTween = require(game.ReplicatedStorage.NumberTween);
    local math_min_ret = math.min(script_Parent.BOOST_DUR_BASE + script_Parent.BOOST_DUR_PER_STICKER * u80, BOOST_DUR_MAX);
    local TimeString = require(game.ReplicatedStorage.TimeString);
    u12.Text = TimeString(BOOST_DUR_BASE);
    local u86 = require(game.ReplicatedStorage.StatModHeap).new({});
    u86:Add(script_Parent.BOOST_MODS_BASE);
    local u87 = 1;

    local function updateTxt() -- Line: 915
        -- upvalues: u12 (ref), TimeString (copy), BOOST_DUR_BASE (ref), u87 (ref), u86 (copy), u13 (ref)
        u12.Text = TimeString(BOOST_DUR_BASE);
        u13.Text = ("<b>Stack Boost (x" .. tostring(u87 - 1) .. ")</b>\n") .. u86:GetDesc();
    end;

    local function incStackCount() -- Line: 929
        -- upvalues: u87 (ref), u83 (ref), u6 (ref), u10 (ref), X (copy), Z (copy), X2 (copy), u7 (ref), Z2 (copy), BOOST_DUR_BASE (ref), BOOST_DUR_PER_STICKER (copy), BOOST_DUR_MAX (copy), u12 (ref), TimeString (copy), u86 (copy), u13 (ref)
        local math_clamp_ret = math.clamp((u87 - 1) / 250, 0, 1);
        u87 = u87 + 1;
        local v88 = u83 + (0.15 - math_clamp_ret * math_clamp_ret * 0.09999999999999999);
        u83 = v88;
        u10.Size = Vector3.new(X, v88, Z);
        u10.Position = Vector3.new(X2, (v88 - u6) * 0.5 + u7, Z2);
        BOOST_DUR_BASE = BOOST_DUR_BASE + BOOST_DUR_PER_STICKER;
        BOOST_DUR_BASE = math.min(BOOST_DUR_BASE, BOOST_DUR_MAX);
        u12.Text = TimeString(BOOST_DUR_BASE);
        u13.Text = ("<b>Stack Boost (x" .. tostring(u87 - 1) .. ")</b>\n") .. u86:GetDesc();
    end;

    u12.Text = TimeString(BOOST_DUR_BASE);
    u13.Text = ("<b>Stack Boost (x" .. tostring(u87 - 1) .. ")</b>\n") .. u86:GetDesc();
    local math_clamp_ret = math.clamp(u80 / 50, 0, 1);
    local u89 = math_clamp_ret * 0.16666665 + 0.16666665;
    local u90 = math_clamp_ret * 0.25 + 0.25;
    local UDim2_new_ret = UDim2.new(0, 0, 0, 0);
    local Size = u5.Size;
    local TopStickerDecal = u9:FindFirstChild("TopStickerDecal", true);
    TopStickerDecal.Transparency = 1;
    local SoundTools = require(game.ReplicatedStorage.SoundTools);
    local u91 = {};
    local u92 = 0;

    for i, v in ipairs(u20) do
        local v93 = script.Sound:Clone();
        v93.SoundId = v;
        v93.Volume = 3;
        u91[i] = v93;
    end;

    local function pushPopUp(u94, p95) -- Line: 982
        -- upvalues: u5 (ref), u89 (copy), u90 (copy), u11 (ref), u92 (ref), u20 (ref), u19 (ref), SoundTools (copy), u91 (copy), NumberTween (copy), Size (copy), UDim2_new_ret (copy), u86 (copy), u87 (ref), u83 (ref), u6 (ref), u10 (ref), X (copy), Z (copy), X2 (copy), u7 (ref), Z2 (copy), BOOST_DUR_BASE (ref), BOOST_DUR_PER_STICKER (copy), BOOST_DUR_MAX (copy), u12 (ref), TimeString (copy), u13 (ref), TopStickerDecal (copy)
        task.wait(u94.AnimTime);
        local u96 = u5:Clone();
        u96.Rotation = -8 + math.random() * 16;
        local math_random_ret = math.random();
        local v97;

        if p95 % 2 == 1 then
            v97 = 0.3333333 - math_random_ret * u89;
        else
            v97 = 0.666666 + math_random_ret * u89;
        end;

        local v98 = 1 - u90 * math.random();
        u96.TextLabel.Text = u94.Desc;
        u96.Position = UDim2.new(v97, 0, v98, 0);
        local ImageLabel = u96.ImageLabel;
        ImageLabel.Image = u94.Image;
        ImageLabel.Size = UDim2.new(0, 0, 0, 0);
        u96.Parent = u11.Frame;
        local v99 = u19[u92 % #u19 + 1];
        local Play = SoundTools.Play;
        local v100 = u91[u92 % #u20 + 1]:Clone();
        local v101 = 15 - math.random() * 30;
        Play(v100, v99 + Vector3.new(0, v101), 10, true, nil);
        u92 = u92 + 1;
        local UDim2_new_ret2 = UDim2.new(0.5, 0, 0.8, 0);
        NumberTween.new({
            Dur = 1,
            EasingStyle = Enum.EasingStyle.Elastic,

            OnUpdate = function(p102) -- Line: 1042, Name: OnUpdate
                -- upvalues: u96 (copy), ImageLabel (copy)
                if not u96.Parent then
                    return;
                end;

                ImageLabel.Size = UDim2.new(p102, 0, p102, 0);
            end,

            OnComplete = function() -- Line: 1048, Name: OnComplete
                -- upvalues: NumberTween (ref), u96 (copy), Size (ref), UDim2_new_ret (ref), UDim2_new_ret2 (copy), u86 (ref), u94 (copy), u87 (ref), u83 (ref), u6 (ref), u10 (ref), X (ref), Z (ref), X2 (ref), u7 (ref), Z2 (ref), BOOST_DUR_BASE (ref), BOOST_DUR_PER_STICKER (ref), BOOST_DUR_MAX (ref), u12 (ref), TimeString (ref), u13 (ref), TopStickerDecal (ref)
                task.wait(0.2);
                NumberTween.new({
                    Dur = 0.2,
                    EasingStyle = Enum.EasingStyle.Quad,

                    OnUpdate = function(p103) -- Line: 1055, Name: OnUpdate
                        -- upvalues: u96 (ref), Size (ref), UDim2_new_ret (ref), UDim2_new_ret2 (ref)
                        local _ = 1 - p103;
                        u96.Size = Size:Lerp(UDim2_new_ret, p103);
                        u96.Position = u96.Position:Lerp(UDim2_new_ret2, p103);
                    end,

                    OnComplete = function() -- Line: 1060, Name: OnComplete
                        -- upvalues: u86 (ref), u94 (ref), u87 (ref), u83 (ref), u6 (ref), u10 (ref), X (ref), Z (ref), X2 (ref), u7 (ref), Z2 (ref), BOOST_DUR_BASE (ref), BOOST_DUR_PER_STICKER (ref), BOOST_DUR_MAX (ref), u12 (ref), TimeString (ref), u13 (ref), TopStickerDecal (ref), u96 (ref)
                        u86:Add(u94.Mods);
                        local math_clamp_ret2 = math.clamp((u87 - 1) / 250, 0, 1);
                        u87 = u87 + 1;
                        local v104 = u83 + (0.15 - math_clamp_ret2 * math_clamp_ret2 * 0.09999999999999999);
                        u83 = v104;
                        u10.Size = Vector3.new(X, v104, Z);
                        u10.Position = Vector3.new(X2, (v104 - u6) * 0.5 + u7, Z2);
                        BOOST_DUR_BASE = BOOST_DUR_BASE + BOOST_DUR_PER_STICKER;
                        BOOST_DUR_BASE = math.min(BOOST_DUR_BASE, BOOST_DUR_MAX);
                        u12.Text = TimeString(BOOST_DUR_BASE);
                        u13.Text = ("<b>Stack Boost (x" .. tostring(u87 - 1) .. ")</b>\n") .. u86:GetDesc();
                        TopStickerDecal.Texture = u94.Image;
                        TopStickerDecal.Transparency = 0;
                        u96:Destroy();
                    end
                }):Play();
            end
        }):Play();
    end;

    u11.Frame.Visible = true;
    task.spawn(function() -- Line: 1080
        -- upvalues: u80 (copy), pushPopUp (copy), StackModifiers (copy), u81 (copy), TopStickerDecal (copy), u1 (ref), math_min_ret (ref), u78 (copy)
        task.wait();

        for i = 1, u80 do
            task.spawn(function() -- Line: 1087
                -- upvalues: pushPopUp (ref), StackModifiers (ref), i (copy)
                task.wait();
                pushPopUp(StackModifiers[i], i);
            end);
            local _ = i;
        end;

        task.wait(u81);
        local v105 = StackModifiers[#StackModifiers];

        if v105 then
            TopStickerDecal.Texture = v105.Image;
        end;

        u1.AnimateCountdown(math_min_ret, u78);
    end);
end;

return u1;