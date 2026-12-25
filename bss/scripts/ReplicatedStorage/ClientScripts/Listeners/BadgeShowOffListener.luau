-- Decompiled with Potassium's decompiler.

local v1 = {};
local Events = require(game.ReplicatedStorage.Events);
local Translate = require(game.ReplicatedStorage.Translate);
local TweenService = game:GetService("TweenService");
local Color3_fromRGB_ret = Color3.fromRGB(254, 200, 9);
local Color3_fromRGB_ret2 = Color3.fromRGB(10, 10, 10);

local function showPopUp(p2, p3, u4) -- Line: 83
    -- upvalues: TweenService (copy)
    local Character = p2.Character;

    if not Character then
        return;
    end;

    local Badges = require(game.ReplicatedStorage.Badges);
    local CharacterGui = require(game.ReplicatedStorage.CharacterGui);
    local WholeImage = Badges.GetWholeImage(p3, u4);
    local Images, v5 = Badges.GetImages(p3, u4);
    local v6 = WholeImage or (v5 or Images);

    if not v6 then
        return;
    end;

    local v7 = CharacterGui.Make(Character);

    if not v7 then
        return;
    end;

    local u8 = v7.ImageLabel:Clone();
    u8.Image = v6;
    u8.Parent = v7;

    if not u8:IsDescendantOf(workspace) then
        u8:Destroy();

        return;
    end;

    if v5 and (Images and not WholeImage) then
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Rim";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.BorderSizePixel = 0;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0);
        ImageLabel.Size = UDim2.new(1.04, 0, 1.04, 0);
        ImageLabel.Image = Images;
        ImageLabel.ImageTransparency = u8.ImageTransparency;
        ImageLabel.Parent = u8;
        u8:GetPropertyChangedSignal("ImageTransparency"):Connect(function() -- Line: 129
            -- upvalues: ImageLabel (copy), u8 (copy)
            ImageLabel.ImageTransparency = u8.ImageTransparency;
        end);
    end;

    local Out = Enum.EasingDirection.Out;
    local Quad = Enum.EasingStyle.Quad;
    local Quint = Enum.EasingStyle.Quint;
    local TweenInfo_new_ret = TweenInfo.new(0.1, Quad, Out);
    local UDim2_new_ret = UDim2.new(1, 0, 1, 0);
    local UDim2_new_ret2 = UDim2.new(0, 0, 0, 0);
    local UDim2_new_ret3 = UDim2.new(1.3, 0, 1.3, 0);
    local UDim2_new_ret4 = UDim2.new(-0.15, 0, -0.4, 0);
    local UDim2_new_ret5 = UDim2.new(1.5, 0, 1.5, 0);
    local UDim2_new_ret6 = UDim2.new(-0.25, 0, -0.4, 0);
    local UDim2_new_ret7 = UDim2.new(0.75, 0, 0.75, 0);
    local UDim2_new_ret8 = UDim2.new(0.125, 0, 0, 0);

    local function stillThere() -- Line: 150
        -- upvalues: u8 (copy)
        return u8:IsDescendantOf(workspace);
    end;

    task.spawn(function() -- Line: 154
        -- upvalues: u8 (copy), TweenService (ref), TweenInfo_new_ret (copy), UDim2_new_ret5 (copy), UDim2_new_ret6 (copy), Out (copy), Quad (copy), UDim2_new_ret7 (copy), UDim2_new_ret8 (copy), UDim2_new_ret3 (copy), UDim2_new_ret4 (copy), u4 (copy), UDim2_new_ret (copy), UDim2_new_ret2 (copy), Quint (copy)
        task.wait();

        if not u8:IsDescendantOf(workspace) then
            return;
        end;

        TweenService:Create(u8, TweenInfo_new_ret, {
            ImageTransparency = 0
        }):Play();
        u8:TweenSizeAndPosition(UDim2_new_ret5, UDim2_new_ret6, Out, Quad, 0.12, true, nil);
        task.wait(0.12);

        if not u8:IsDescendantOf(workspace) then
            return;
        end;

        u8:TweenSizeAndPosition(UDim2_new_ret7, UDim2_new_ret8, Out, Quad, 0.1, true, nil);
        task.wait(0.1);

        if not u8:IsDescendantOf(workspace) then
            return;
        end;

        u8:TweenSizeAndPosition(UDim2_new_ret3, UDim2_new_ret4, Out, Quad, 0.15, true, nil);
        local success, result = pcall(function() -- Line: 177
            -- upvalues: u8 (ref), u4 (ref)
            require(game.ReplicatedStorage.Gui.BadgeMenu).GlimmerOnce(u8, u4, 1.065);
        end);

        if not success then
            warn("BadgeShowOffListener: no stripe of light (" .. tostring(result) .. ")");
        end;

        task.wait(2.23);

        if not u8:IsDescendantOf(workspace) then
            return;
        end;

        u8:TweenSizeAndPosition(UDim2_new_ret, UDim2_new_ret2, Out, Quint, 0.12, true, nil);
        TweenService:Create(u8, TweenInfo_new_ret, {
            ImageTransparency = 1
        }):Play();
        task.wait(0.2);
        u8:Destroy();
    end);
end;

local function showChatLine(p9, p10) -- Line: 200
    -- upvalues: Translate (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local TextChannels = game:GetService("TextChatService"):FindFirstChild("TextChannels");

    if TextChannels then
        TextChannels = TextChannels:FindFirstChild("RBXSystem");
    end;

    if not TextChannels then
        return;
    end;

    local v11 = "[" .. Translate(p9) .. "]";

    if type(p10) == "number" and p10 >= 2 then
        local v12 = "<font color=\"#" .. Color3_fromRGB_ret:ToHex() .. "\">" .. v11 .. "</font>";
        v11 = "<mark color=\"#" .. Color3_fromRGB_ret2:ToHex() .. "\" transparency=\"" .. 0.3 .. "\">" .. v12 .. "</mark>";
    end;

    TextChannels:DisplaySystemMessage("<i>" .. v11 .. "</i>");
end;

local function onShowOff(p13, p14, p15, p16) -- Line: 224
    -- upvalues: showPopUp (copy), showChatLine (copy)
    if typeof(p13) == "Instance" and (p13:IsA("Player") and (type(p14) == "string" and type(p15) == "number")) then
        local success, result = pcall(showPopUp, p13, p14, p15);

        if not success then
            warn("BadgeShowOffListener: the badge wasn\'t shown (" .. tostring(result) .. ")");
        end;
    end;

    if type(p16) == "string" then
        local success, result = pcall(showChatLine, p16, p15);

        if not success then
            warn("BadgeShowOffListener: the chat line wasn\'t written (" .. tostring(result) .. ")");
        end;
    end;
end;

local success, result = pcall(function() -- Line: 248
    -- upvalues: Events (copy), onShowOff (copy)
    Events.ClientListen("BadgeShowOffEvent", onShowOff);
end);

if not success then
    warn("BadgeShowOffListener: not listening (" .. tostring(result) .. ")");
end;

return v1;