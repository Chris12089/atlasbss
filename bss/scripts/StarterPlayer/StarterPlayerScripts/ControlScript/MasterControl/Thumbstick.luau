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

function v1.Enable(p8) -- Line: 34
    -- upvalues: u2 (ref)
    u2.Visible = true;
end;

function v1.Disable(p9) -- Line: 38
    -- upvalues: u2 (ref), u4 (ref)
    u2.Visible = false;
    u4();
end;

function v1.Create(p10, p11) -- Line: 43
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

    local v12 = math.min(p11.AbsoluteSize.x, p11.AbsoluteSize.y) <= 500;
    local u13 = v12 and 70 or 120;
    local u14 = v12 and UDim2.new(0, u13 / 2 - 10, 1, -u13 - 20) or UDim2.new(0, u13 / 2, 1, -u13 * 1.75);
    u2 = Instance.new("Frame");
    u2.Name = "ThumbstickFrame";
    u2.Active = true;
    u2.Visible = false;
    u2.Size = UDim2.new(0, u13, 0, u13);
    u2.Position = u14;
    u2.BackgroundTransparency = 1;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "OuterImage";
    ImageLabel.Image = "rbxasset://textures/ui/TouchControlsSheet.png";
    ImageLabel.ImageRectOffset = Vector2.new();
    ImageLabel.ImageRectSize = Vector2.new(220, 220);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.new(0, u13, 0, u13);
    ImageLabel.Position = UDim2.new(0, 0, 0, 0);
    ImageLabel.Parent = u2;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "StickImage";
    ImageLabel2.Image = "rbxasset://textures/ui/TouchControlsSheet.png";
    ImageLabel2.ImageRectOffset = Vector2.new(220, 0);
    ImageLabel2.ImageRectSize = Vector2.new(111, 111);
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.Size = UDim2.new(0, u13 / 2, 0, u13 / 2);
    ImageLabel2.Position = UDim2.new(0, u13 / 2 - u13 / 4, 0, u13 / 2 - u13 / 4);
    ImageLabel2.ZIndex = 2;
    ImageLabel2.Parent = u2;
    local u15 = nil;

    local function doMove(p16) -- Line: 94
        -- upvalues: script_Parent (ref), u7 (ref), u13 (copy)
        script_Parent:AddToPlayerMovement(-u7);
        u7 = p16 / (u13 / 2);
        local magnitude = u7.magnitude;

        if magnitude < 0.05 then
            u7 = Vector3.new();
        else
            u7 = u7.unit * ((magnitude - 0.05) / 0.95);
            u7 = Vector3.new(u7.x, 0, u7.y);
        end;

        script_Parent:AddToPlayerMovement(u7);
    end;

    local function moveStick(p17) -- Line: 113
        -- upvalues: u15 (ref), u2 (ref), ImageLabel2 (copy)
        local Vector2_new_ret = Vector2.new(p17.x - u15.x, p17.y - u15.y);
        local math_min_ret = math.min(Vector2_new_ret.magnitude, u2.AbsoluteSize.x / 2);
        local v18 = Vector2_new_ret.unit * math_min_ret;
        ImageLabel2.Position = UDim2.new(0, v18.x + ImageLabel2.AbsoluteSize.x / 2, 0, v18.y + ImageLabel2.AbsoluteSize.y / 2);
    end;

    u2.InputBegan:connect(function(p19) -- Line: 130
        -- upvalues: u3 (ref), u2 (ref), u15 (ref)
        if u3 or (p19.UserInputType ~= Enum.UserInputType.Touch or p19.UserInputState ~= Enum.UserInputState.Begin) then
            return;
        end;

        u3 = p19;
        u2.Position = UDim2.new(0, p19.Position.x - u2.Size.X.Offset / 2, 0, p19.Position.y - u2.Size.Y.Offset / 2);
        u15 = Vector2.new(u2.AbsolutePosition.x + u2.AbsoluteSize.x / 2, u2.AbsolutePosition.y + u2.AbsoluteSize.y / 2);
        Vector2.new(p19.Position.x - u15.x, p19.Position.y - u15.y);
    end);
    u5 = UserInputService.TouchMoved:connect(function(p20, p21) -- Line: 145
        -- upvalues: u3 (ref), u15 (ref), u2 (ref), script_Parent (ref), u7 (ref), u13 (copy), moveStick (copy)
        if p20 == u3 then
            u15 = Vector2.new(u2.AbsolutePosition.x + u2.AbsoluteSize.x / 2, u2.AbsolutePosition.y + u2.AbsoluteSize.y / 2);
            local Vector2_new_ret = Vector2.new(p20.Position.x - u15.x, p20.Position.y - u15.y);
            script_Parent:AddToPlayerMovement(-u7);
            u7 = Vector2_new_ret / (u13 / 2);
            local magnitude = u7.magnitude;

            if magnitude < 0.05 then
                u7 = Vector3.new();
            else
                u7 = u7.unit * ((magnitude - 0.05) / 0.95);
                u7 = Vector3.new(u7.x, 0, u7.y);
            end;

            script_Parent:AddToPlayerMovement(u7);
            moveStick(p20.Position);
        end;
    end);

    u4 = function() -- Line: 155
        -- upvalues: u2 (ref), u14 (copy), ImageLabel2 (copy), u13 (copy), u3 (ref), script_Parent (ref), u7 (ref)
        u2.Position = u14;
        ImageLabel2.Position = UDim2.new(0, u2.Size.X.Offset / 2 - u13 / 4, 0, u2.Size.Y.Offset / 2 - u13 / 4);
        u3 = nil;
        script_Parent:AddToPlayerMovement(-u7);
        u7 = Vector3.new(0, 0, 0);
        script_Parent:SetIsJumping(false);
    end;

    u6 = UserInputService.TouchEnded:connect(function(p22, p23) -- Line: 165
        -- upvalues: u3 (ref), u4 (ref)
        if p22 == u3 then
            u4();
        end;
    end);
    GuiService.MenuOpened:connect(function() -- Line: 171
        -- upvalues: u3 (ref), u4 (ref)
        if u3 then
            u4();
        end;
    end);
    u2.Parent = p11;
end;

return v1;