-- Decompiled with Potassium's decompiler.

local u1 = {};
local Events = require(game.ReplicatedStorage.Events);
local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local BeePopUp = game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("BeePopUp");
local u2 = {
    Frame = BeePopUp.BackgroundColor3,
    DescBackground = BeePopUp.DescBackground.BackgroundColor3,
    Action = BeePopUp.Action.BackgroundColor3
};
ScreenInfo.ResizeGui(BeePopUp);
local TextSize = BeePopUp.TypeName.TextSize;
local Size = BeePopUp.Size;
local u3 = Size:lerp(UDim2.new(), 0.98);
local Size2 = BeePopUp.Discovered.Size;
local u4 = Size2:lerp(UDim2.new(), 0.9);
local Size3 = BeePopUp.Thumbnail.Size;
local u5 = Size3:lerp(UDim2.new(), 0.75);
local Position = BeePopUp.Thumbnail.Position;
local u6 = Position:lerp(UDim2.new(0.5, 0, 1, 0), 0.5);
BeePopUp.Visible = false;
local u7 = false;
local u8 = nil;
local u9 = nil;
local u10 = -1;
local u11 = 0;
local u12 = false;

local function setToType(p13, p14) -- Line: 61
    -- upvalues: BeeTypes (copy), u12 (ref), BeePopUp (copy), TextSize (copy)
    local Type = BeeTypes:GetType(p13);
    local v15 = p13 .. " Bee!";
    u12 = -1;

    if p14 == true then
        u12 = 1.5;
    end;

    if Type.Rarity == "Epic" then
        v15 = v15 .. "!";
    elseif Type.Rarity == "Legendary" or Type.Rarity == "Event" then
        v15 = v15 .. "!!";

        if not p14 then
            u12 = 0.5;
        end;
    elseif Type.Rarity == "Mythic" then
        v15 = v15 .. "!!!";
        u12 = 1.5;
    end;

    if p14 then
        v15 = "⭐ Gifted " .. v15 .. " ⭐";
        script.GiftedSong:Play();
    else
        local v16 = script:FindFirstChild(Type.Rarity .. "Song");

        if v16 then
            v16:Play();
        end;
    end;

    BeePopUp.TypeName.Text = v15;

    if string.len(v15) >= 28 then
        BeePopUp.TypeName.TextScaled = false;
        BeePopUp.TypeName.TextSize = math.floor(TextSize * 0.75 + 0.5);
        BeePopUp.TypeName.TextXAlignment = Enum.TextXAlignment.Center;
    else
        BeePopUp.TypeName.TextScaled = true;
        BeePopUp.TypeName.TextSize = TextSize;
        BeePopUp.TypeName.TextXAlignment = Enum.TextXAlignment.Left;
    end;

    BeePopUp.TypeName.TextColor3 = Type.RarityColor3;
    BeePopUp.DescBackground.Description.Text = Type.Description;

    if p14 then
        BeePopUp.Thumbnail.Image = Type.GiftedThumbnail;
    else
        BeePopUp.Thumbnail.Image = Type.Thumbnail;
    end;

    local ColorAndRarity = BeePopUp:FindFirstChild("ColorAndRarity");
    ColorAndRarity.BackgroundColor3 = Type.ColorType3;
    ColorAndRarity.BorderColor3 = Type.ColorType3:lerp(Color3.new(), 0.5);
    ColorAndRarity.TextColor3 = Type.RarityColor3;
    local Rarity = Type.Rarity;

    if Type.ColorType == "None" then
        ColorAndRarity.BackgroundColor3 = Type.ColorType3:lerp(Color3.new(), 0.2);
    else
        Rarity = Type.ColorType .. " " .. Rarity;
    end;

    ColorAndRarity.Text = Rarity;
end;

local u17 = false;
local u18 = "RoyalJelly";
local u19 = {};

local function cancelMutationAnimation() -- Line: 166
    -- upvalues: u19 (ref)
    if u19 then
        for _, v in ipairs(u19) do
            v:Cancel();
            v:Destroy();
        end;

        u19 = nil;
    end;
end;

local function animateMutation(p20) -- Line: 178
    -- upvalues: cancelMutationAnimation (copy)
    cancelMutationAnimation();
    local TweenService = game:GetService("TweenService");
    local v21 = {};
    local UDim2_new_ret = UDim2.new(0.25, 0, 0.538, 0);
    local UDim2_new_ret2 = UDim2.new(-0.224, 0, 0.538, 0);
    p20.Position = UDim2_new_ret;
    local v22 = TweenService:Create(p20, TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false), {
        Position = UDim2_new_ret2
    });
    table.insert(v21, v22);
    p20.Rotation = -5;
    local v23 = TweenService:Create(p20, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Rotation = 5
    });
    table.insert(v21, v23);

    for _, v in ipairs(v21) do
        v:Play();
    end;
end;

function u1.Show(p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34) -- Line: 218
    -- upvalues: u10 (ref), u11 (ref), u7 (ref), setToType (copy), BeePopUp (copy), Size (copy), Size2 (copy), Size3 (copy), u3 (copy), u4 (copy), u5 (copy), u6 (copy), Position (copy), u8 (ref), u9 (ref), u18 (ref), u17 (ref), u12 (ref), Events (copy), u2 (copy), animateMutation (copy), u1 (copy)
    u10 = u10 + 1;
    u11 = tick();
    u7 = true;
    setToType(p24, p28);
    BeePopUp.Discovered.Visible = p25;
    BeePopUp.Visible = true;

    if p26 then
        BeePopUp.Action.Text = " Your " .. p26 .. " Bee transformed into a... ";
        BeePopUp.Action.TextSize = 16;
    elseif p34 then
        BeePopUp.Action.Text = " ";
        BeePopUp.Action.TextSize = 22;
    else
        BeePopUp.Action.Text = " You hatched a... ";
        BeePopUp.Action.TextSize = 22;
    end;

    if p27 then
        BeePopUp.Size = Size;
        BeePopUp.Discovered.Size = Size2;
        BeePopUp.Thumbnail.Size = Size3;
    else
        BeePopUp.Size = u3;
        BeePopUp:TweenSize(Size, "Out", "Back", 0.35, true);
        BeePopUp.Discovered.Size = u4;
        BeePopUp.Discovered:TweenSize(Size2, "Out", "Bounce", 1.2, true);
        BeePopUp.Thumbnail.Size = u5;
        BeePopUp.Thumbnail.Position = u6;
        BeePopUp.Thumbnail:TweenSizeAndPosition(Size3, Position, "Out", "Elastic", 2.5, true);
    end;

    if p29 then
        u8 = p30;
        u9 = p31;
        local v35 = p32 or "RoyalJelly";

        if v35 ~= u18 then
            u18 = v35;
            local EggTypes = require(game.ReplicatedStorage.EggTypes);
            BeePopUp.JellyReroll.ImageLabel.Image = EggTypes.Get(u18).Icon or "rbxassetid://1471882621";
        end;

        if not u17 then
            u17 = true;
            local u36 = false;
            BeePopUp.JellyReroll.MouseButton1Click:connect(function() -- Line: 281
                -- upvalues: u8 (ref), u9 (ref), u11 (ref), u12 (ref), u36 (ref), u18 (ref), Events (ref)
                if not (u8 and u9) then
                    return;
                end;

                if tick() - u11 < u12 then
                    return;
                end;

                if u36 then
                    return;
                end;

                u36 = true;
                local v37 = require(game.ReplicatedStorage.EggTypes).Get(u18);

                if not require(game.ReplicatedStorage.HiveReach).ClientCheck("use " .. (v37 and v37.DisplayName or "that")) then
                    u36 = false;

                    return;
                end;

                local success, result = pcall(function() -- Line: 305
                    -- upvalues: u8 (ref), u9 (ref)
                    return require(game.ReplicatedStorage.Gui.HiveComboWarning).Confirm(u8, u9);
                end);

                if success and not result then
                    u36 = false;

                    return;
                end;

                local v38, v39, v40, v41, v42 = Events.ClientCall("ConstructHiveCellFromEgg", u8, u9, u18);

                if v39 then
                    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
                    ClientStatCache:Set({ "Eggs", u18 }, v38);
                    ClientStatCache:Set("DiscoveredBees", v41);
                    ClientStatCache:Set("Honeycomb", v40);
                    ClientStatCache:Set({ "Totals", "EggUses" }, v42);
                    require(game.ReplicatedStorage.GateManager).UpdateGateColors();
                end;

                u36 = false;
            end);
        end;
    end;

    BeePopUp.JellyReroll.Visible = p29;

    if p28 then
        if not BeePopUp:FindFirstChild("BeePopUpColorChange") then
            script.BeePopUpColorChange:Clone().Parent = BeePopUp;
        end;
    else
        if BeePopUp:FindFirstChild("BeePopUpColorChange") then
            BeePopUp.BeePopUpColorChange:Destroy();
        end;

        BeePopUp.BackgroundColor3 = u2.Frame;
        BeePopUp.DescBackground.BackgroundColor3 = u2.DescBackground;
        BeePopUp.Action.BackgroundColor3 = u2.Action;
    end;

    if p33 then
        BeePopUp.MutationFrame.MutationLabel.Text = p33;
        BeePopUp.MutationFrame.Visible = true;
        animateMutation(BeePopUp.MutationFrame);
    else
        BeePopUp.MutationFrame.Visible = false;
    end;

    if game:GetService("UserInputService").GamepadEnabled then
        game:GetService("ContextActionService"):BindAction("BeePopUpGamepadButtonClose", function(p43, p44, p45) -- Line: 389
            -- upvalues: u7 (ref), u1 (ref)
            if p44 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            if not u7 then
                return Enum.ContextActionResult.Pass;
            end;

            u1.Close();
        end, false, Enum.KeyCode.ButtonB);
    end;
end;

function u1.Close(p46) -- Line: 399
    -- upvalues: u7 (ref), BeePopUp (copy), u3 (copy), u4 (copy), u5 (copy), u6 (copy)
    u7 = false;

    if game:GetService("UserInputService").GamepadEnabled then
        game:GetService("ContextActionService"):UnbindAction("BeePopUpGamepadButtonClose");
    end;

    if not p46 then
        BeePopUp:TweenSize(u3, "Out", "Quint", 0.2, true, function(p47) -- Line: 419
            -- upvalues: BeePopUp (ref)
            if p47 ~= Enum.TweenStatus.Completed then
                return;
            end;

            BeePopUp.Visible = false;
        end);
        BeePopUp.Discovered:TweenSize(u4, "Out", "Quint", 0.1, true, function(p48) -- Line: 428
            -- upvalues: BeePopUp (ref)
            if p48 ~= Enum.TweenStatus.Completed then
                return;
            end;

            BeePopUp.Discovered.Visible = false;
        end);
        BeePopUp.Thumbnail:TweenSizeAndPosition(u5, u6, "Out", "Quint", 0.1, true, function(p49) -- Line: 437
            -- upvalues: BeePopUp (ref)
            if p49 ~= Enum.TweenStatus.Completed then
                return;
            end;

            BeePopUp.Discovered.Visible = false;
        end);

        return;
    end;

    BeePopUp.Visible = false;
    BeePopUp.Size = u3;
    BeePopUp.Discovered.Visible = false;
    BeePopUp.Discovered.Size = u4;
    BeePopUp.Thumbnail.Size = u5;
    BeePopUp.Thumbnail.Position = u6;
end;

u1.Close(true);
BeePopUp.CloseOverlay.MouseButton1Click:Connect(function() -- Line: 452
    -- upvalues: u1 (copy)
    u1.Close();
end);
BeePopUp.CloseButton.MouseButton1Click:Connect(function() -- Line: 456
    -- upvalues: u1 (copy)
    u1.Close();
end);
Events.ClientListen("BeePopup", function(p50, p51, p52, p53, p54, p55, p56, p57, p58) -- Line: 463
    -- upvalues: u1 (copy)
    u1.Show(p50, p51, p52, false, p53, p54, p55, p56, p57, p58);
end);

return u1;