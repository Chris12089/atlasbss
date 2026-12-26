-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local script_Parent = require(script.Parent);
local v1 = {};

while not Players.LocalPlayer do
    task.wait();
end;

local _ = Players.LocalPlayer;
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = Vector3.new(0, 0, 0);

local function createArrowLabel(p8, p9, p10, p11, p12, p13) -- Line: 35
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p8;
    ImageLabel.Image = "rbxasset://textures/ui/DPadSheet.png";
    ImageLabel.ImageRectOffset = p12;
    ImageLabel.ImageRectSize = p13;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ImageColor3 = Color3.new(0.7450980392156863, 0.7450980392156863, 0.7450980392156863);
    ImageLabel.Size = p11;
    ImageLabel.Position = p10;
    ImageLabel.Parent = p9;

    return ImageLabel;
end;

function v1.Enable(p14) -- Line: 51
    -- upvalues: u2 (ref)
    u2.Visible = true;
end;

function v1.Disable(p15) -- Line: 55
    -- upvalues: u2 (ref), u4 (ref)
    u2.Visible = false;
    u4();
end;

function v1.Create(p16, p17) -- Line: 60
    -- upvalues: u2 (ref), u5 (ref), u6 (ref), script_Parent (copy), u7 (ref), u3 (ref), UserInputService (copy), u4 (ref), GuiService (copy)
    if u2 then
        u2:Destroy();
        u2 = nil;

        if u5 then
            u5:disconnect();
            u5 = nil;
        end;

        if u6 then
            u6:disconnect();
            u6 = nil;
        end;
    end;

    local v18 = math.min(p17.AbsoluteSize.x, p17.AbsoluteSize.y) <= 500;
    local u19 = v18 and 70 or 120;
    local u20 = v18 and UDim2.new(0, u19 * 1.25, 1, -u19 - 20) or UDim2.new(0, u19 / 2 - 10, 1, -u19 * 1.75 - 10);
    u2 = Instance.new("Frame");
    u2.Name = "ThumbpadFrame";
    u2.Visible = false;
    u2.Active = true;
    u2.Size = UDim2.new(0, u19 + 20, 0, u19 + 20);
    u2.Position = u20;
    u2.BackgroundTransparency = 1;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "OuterImage";
    ImageLabel.Image = "rbxasset://textures/ui/TouchControlsSheet.png";
    ImageLabel.ImageRectOffset = Vector2.new(0, 0);
    ImageLabel.ImageRectSize = Vector2.new(220, 220);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.new(0, u19, 0, u19);
    ImageLabel.Position = UDim2.new(0, 10, 0, 10);
    ImageLabel.Parent = u2;
    local u21 = v18 and UDim2.new(0, 32, 0, 32) or UDim2.new(0, 64, 0, 64);
    local UDim2_new_ret = UDim2.new(0, u21.X.Offset * 2, 0, u21.Y.Offset * 2);
    local Vector2_new_ret = Vector2.new(110, 110);
    local u22 = v18 and -4 or -9;
    local u23 = v18 and -28 or -55;
    local UDim2_new_ret2 = UDim2.new(0.5, -u21.X.Offset / 2, 1, u23);
    local Vector2_new_ret2 = Vector2.new(8, 8);
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "DownArrow";
    ImageLabel2.Image = "rbxasset://textures/ui/DPadSheet.png";
    ImageLabel2.ImageRectOffset = Vector2_new_ret2;
    ImageLabel2.ImageRectSize = Vector2_new_ret;
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.ImageColor3 = Color3.new(0.7450980392156863, 0.7450980392156863, 0.7450980392156863);
    ImageLabel2.Size = u21;
    ImageLabel2.Position = UDim2_new_ret2;
    ImageLabel2.Parent = ImageLabel;
    local UDim2_new_ret3 = UDim2.new(0.5, -u21.X.Offset / 2, 0, u22);
    local Vector2_new_ret3 = Vector2.new(8, 266);
    local ImageLabel3 = Instance.new("ImageLabel");
    ImageLabel3.Name = "UpArrow";
    ImageLabel3.Image = "rbxasset://textures/ui/DPadSheet.png";
    ImageLabel3.ImageRectOffset = Vector2_new_ret3;
    ImageLabel3.ImageRectSize = Vector2_new_ret;
    ImageLabel3.BackgroundTransparency = 1;
    ImageLabel3.ImageColor3 = Color3.new(0.7450980392156863, 0.7450980392156863, 0.7450980392156863);
    ImageLabel3.Size = u21;
    ImageLabel3.Position = UDim2_new_ret3;
    ImageLabel3.Parent = ImageLabel;
    local UDim2_new_ret4 = UDim2.new(0, u22, 0.5, -u21.Y.Offset / 2);
    local Vector2_new_ret4 = Vector2.new(137, 137);
    local ImageLabel4 = Instance.new("ImageLabel");
    ImageLabel4.Name = "LeftArrow";
    ImageLabel4.Image = "rbxasset://textures/ui/DPadSheet.png";
    ImageLabel4.ImageRectOffset = Vector2_new_ret4;
    ImageLabel4.ImageRectSize = Vector2_new_ret;
    ImageLabel4.BackgroundTransparency = 1;
    ImageLabel4.ImageColor3 = Color3.new(0.7450980392156863, 0.7450980392156863, 0.7450980392156863);
    ImageLabel4.Size = u21;
    ImageLabel4.Position = UDim2_new_ret4;
    ImageLabel4.Parent = ImageLabel;
    local UDim2_new_ret5 = UDim2.new(1, u23, 0.5, -u21.Y.Offset / 2);
    local Vector2_new_ret5 = Vector2.new(8, 137);
    local ImageLabel5 = Instance.new("ImageLabel");
    ImageLabel5.Name = "RightArrow";
    ImageLabel5.Image = "rbxasset://textures/ui/DPadSheet.png";
    ImageLabel5.ImageRectOffset = Vector2_new_ret5;
    ImageLabel5.ImageRectSize = Vector2_new_ret;
    ImageLabel5.BackgroundTransparency = 1;
    ImageLabel5.ImageColor3 = Color3.new(0.7450980392156863, 0.7450980392156863, 0.7450980392156863);
    ImageLabel5.Size = u21;
    ImageLabel5.Position = UDim2_new_ret5;
    ImageLabel5.Parent = ImageLabel;

    local function doTween(p24, p25, p26) -- Line: 109
        p24:TweenSizeAndPosition(p25, p26, Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
    end;

    local u27 = nil;
    local u28 = false;
    local u29 = false;
    local u30 = false;
    local u31 = false;

    local function doMove(p32) -- Line: 118
        -- upvalues: script_Parent (ref), u7 (ref), u27 (ref), u19 (copy), u30 (ref), u31 (ref), ImageLabel3 (copy), UDim2_new_ret (copy), u21 (copy), u22 (copy), ImageLabel2 (copy), u23 (copy), u28 (ref), u29 (ref), ImageLabel5 (copy), ImageLabel4 (copy)
        script_Parent:AddToPlayerMovement(-u7);
        u7 = (Vector2.new(p32.x, p32.y) - u27) / (u19 / 2);
        local magnitude = u7.magnitude;

        if magnitude < 0.1 then
            u7 = Vector3.new(0, 0, 0);
        else
            u7 = u7.unit * ((magnitude - 0.1) / 0.9);

            if u7.magnitude == 0 then
                u7 = Vector3.new(0, 0, 0);
            else
                u7 = Vector3.new(u7.x, 0, u7.y).Unit;
            end;
        end;

        script_Parent:AddToPlayerMovement(u7);
        local v33 = u7:Dot(Vector3.new(0, 0, -1));
        local v34 = u7:Dot(Vector3.new(1, 0, 0));

        if v33 > 0.5 then
            if not u30 then
                u30 = true;
                u31 = false;
                ImageLabel3:TweenSizeAndPosition(UDim2_new_ret, UDim2.new(0.5, -u21.X.Offset, 0, u22 - u21.Y.Offset * 1.5), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
                ImageLabel2:TweenSizeAndPosition(u21, UDim2.new(0.5, -u21.X.Offset / 2, 1, u23), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
            end;
        elseif v33 < -0.5 then
            if not u31 then
                u31 = true;
                u30 = false;
                ImageLabel2:TweenSizeAndPosition(UDim2_new_ret, UDim2.new(0.5, -u21.X.Offset, 1, u23 + u21.Y.Offset / 2), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
                ImageLabel3:TweenSizeAndPosition(u21, UDim2.new(0.5, -u21.X.Offset / 2, 0, u22), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
            end;
        else
            u30 = false;
            u31 = false;
            ImageLabel2:TweenSizeAndPosition(u21, UDim2.new(0.5, -u21.X.Offset / 2, 1, u23), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
            ImageLabel3:TweenSizeAndPosition(u21, UDim2.new(0.5, -u21.X.Offset / 2, 0, u22), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
        end;

        if v34 > 0.5 then
            if not u28 then
                u28 = true;
                u29 = false;
                ImageLabel5:TweenSizeAndPosition(UDim2_new_ret, UDim2.new(1, u23 + u21.X.Offset / 2, 0.5, -u21.Y.Offset), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
                ImageLabel4:TweenSizeAndPosition(u21, UDim2.new(0, u22, 0.5, -u21.Y.Offset / 2), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
            end;
        elseif v34 < -0.5 then
            if not u29 then
                u29 = true;
                u28 = false;
                ImageLabel4:TweenSizeAndPosition(UDim2_new_ret, UDim2.new(0, u22 - u21.X.Offset * 1.5, 0.5, -u21.Y.Offset), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
                ImageLabel5:TweenSizeAndPosition(u21, UDim2.new(1, u23, 0.5, -u21.Y.Offset / 2), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
            end;
        else
            u28 = false;
            u29 = false;
            ImageLabel4:TweenSizeAndPosition(u21, UDim2.new(0, u22, 0.5, -u21.Y.Offset / 2), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
            ImageLabel5:TweenSizeAndPosition(u21, UDim2.new(1, u23, 0.5, -u21.Y.Offset / 2), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
        end;
    end;

    u2.InputBegan:connect(function(p35) -- Line: 180
        -- upvalues: u3 (ref), u2 (ref), u27 (ref), doMove (copy)
        if u3 or (p35.UserInputType ~= Enum.UserInputType.Touch or p35.UserInputState ~= Enum.UserInputState.Begin) then
            return;
        end;

        u2.Position = UDim2.new(0, p35.Position.x - u2.AbsoluteSize.x / 2, 0, p35.Position.y - u2.Size.Y.Offset / 2);
        u27 = Vector2.new(u2.AbsolutePosition.x + u2.AbsoluteSize.x / 2, u2.AbsolutePosition.y + u2.AbsoluteSize.y / 2);
        doMove(p35.Position);
        u3 = p35;
    end);
    u5 = UserInputService.TouchMoved:connect(function(p36, p37) -- Line: 195
        -- upvalues: u3 (ref), doMove (copy)
        if p36 == u3 then
            doMove(u3.Position);
        end;
    end);

    u4 = function() -- Line: 201
        -- upvalues: script_Parent (ref), u7 (ref), u2 (ref), u20 (copy), u3 (ref), u30 (ref), u31 (ref), u29 (ref), u28 (ref), ImageLabel2 (copy), u21 (copy), u23 (copy), ImageLabel3 (copy), u22 (copy), ImageLabel4 (copy), ImageLabel5 (copy)
        script_Parent:AddToPlayerMovement(-u7);
        u7 = Vector3.new(0, 0, 0);
        script_Parent:SetIsJumping(false);
        u2.Position = u20;
        u3 = nil;
        u30 = false;
        u31 = false;
        u29 = false;
        u28 = false;
        ImageLabel2:TweenSizeAndPosition(u21, UDim2.new(0.5, -u21.X.Offset / 2, 1, u23), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
        ImageLabel3:TweenSizeAndPosition(u21, UDim2.new(0.5, -u21.X.Offset / 2, 0, u22), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
        ImageLabel4:TweenSizeAndPosition(u21, UDim2.new(0, u22, 0.5, -u21.Y.Offset / 2), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
        ImageLabel5:TweenSizeAndPosition(u21, UDim2.new(1, u23, 0.5, -u21.Y.Offset / 2), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 0.15, true);
    end;

    u6 = UserInputService.TouchEnded:connect(function(p38) -- Line: 215
        -- upvalues: u3 (ref), u4 (ref)
        if p38 == u3 then
            u4();
        end;
    end);
    GuiService.MenuOpened:connect(function() -- Line: 221
        -- upvalues: u3 (ref), u4 (ref)
        if u3 then
            u4();
        end;
    end);
    u2.Parent = p17;
end;

return v1;