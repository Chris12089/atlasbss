-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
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
local u5 = {
    Vector3.new(1, 0, 0),
    (Vector3.new(1, 0, 1)).Unit,
    Vector3.new(0, 0, 1),
    (Vector3.new(-1, 0, 1)).Unit,
    Vector3.new(-1, 0, 0),
    (Vector3.new(-1, 0, -1)).Unit,
    Vector3.new(0, 0, -1),
    (Vector3.new(1, 0, -1)).Unit
};
local math_atan2 = math.atan2;
local math_floor = math.floor;

local function createArrowLabel(p6, p7, p8, p9, p10) -- Line: 45
    -- upvalues: u2 (ref)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p6;
    ImageLabel.Image = "rbxasset://textures/ui/DPadSheet.png";
    ImageLabel.ImageRectOffset = p9;
    ImageLabel.ImageRectSize = p10;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = p8;
    ImageLabel.Position = p7;
    ImageLabel.Parent = u2;

    return ImageLabel;
end;

local function getCenterPosition() -- Line: 59
    -- upvalues: u2 (ref)
    return Vector2.new(u2.AbsolutePosition.x + u2.AbsoluteSize.x / 2, u2.AbsolutePosition.y + u2.AbsoluteSize.y / 2);
end;

function v1.Enable(p11) -- Line: 64
    -- upvalues: u2 (ref)
    u2.Visible = true;
end;

function v1.Disable(p12) -- Line: 68
    -- upvalues: u2 (ref), u4 (ref)
    u2.Visible = false;
    u4();
end;

function v1.Create(p13, p14) -- Line: 73
    -- upvalues: u2 (ref), script_Parent (copy), math_atan2 (copy), math_floor (copy), u5 (copy), u3 (ref), u4 (ref), GuiService (copy)
    if u2 then
        u2:Destroy();
        u2 = nil;
    end;

    local UDim2_new_ret = UDim2.new(0, 10, 1, -230);
    u2 = Instance.new("Frame");
    u2.Name = "DPadFrame";
    u2.Active = true;
    u2.Visible = false;
    u2.Size = UDim2.new(0, 192, 0, 192);
    u2.Position = UDim2_new_ret;
    u2.BackgroundTransparency = 1;
    local UDim2_new_ret2 = UDim2.new(0, 23, 0, 23);
    local UDim2_new_ret3 = UDim2.new(0, 64, 0, 64);
    local Vector2_new_ret = Vector2.new(46, 46);
    local Vector2_new_ret2 = Vector2.new(128, 128);
    local UDim2_new_ret4 = UDim2.new(0.5, -32, 1, -64);
    local Vector2_new_ret3 = Vector2.new(0, 0);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "BackButton";
    ImageLabel.Image = "rbxasset://textures/ui/DPadSheet.png";
    ImageLabel.ImageRectOffset = Vector2_new_ret3;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2_new_ret3;
    ImageLabel.Position = UDim2_new_ret4;
    ImageLabel.Parent = u2;
    local UDim2_new_ret5 = UDim2.new(0.5, -32, 0, 0);
    local Vector2_new_ret4 = Vector2.new(0, 258);
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "ForwardButton";
    ImageLabel2.Image = "rbxasset://textures/ui/DPadSheet.png";
    ImageLabel2.ImageRectOffset = Vector2_new_ret4;
    ImageLabel2.ImageRectSize = Vector2_new_ret2;
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.Size = UDim2_new_ret3;
    ImageLabel2.Position = UDim2_new_ret5;
    ImageLabel2.Parent = u2;
    local UDim2_new_ret6 = UDim2.new(0, 0, 0.5, -32);
    local Vector2_new_ret5 = Vector2.new(129, 129);
    local ImageLabel3 = Instance.new("ImageLabel");
    ImageLabel3.Name = "LeftButton";
    ImageLabel3.Image = "rbxasset://textures/ui/DPadSheet.png";
    ImageLabel3.ImageRectOffset = Vector2_new_ret5;
    ImageLabel3.ImageRectSize = Vector2_new_ret2;
    ImageLabel3.BackgroundTransparency = 1;
    ImageLabel3.Size = UDim2_new_ret3;
    ImageLabel3.Position = UDim2_new_ret6;
    ImageLabel3.Parent = u2;
    local UDim2_new_ret7 = UDim2.new(1, -64, 0.5, -32);
    local Vector2_new_ret6 = Vector2.new(0, 129);
    local ImageLabel4 = Instance.new("ImageLabel");
    ImageLabel4.Name = "RightButton";
    ImageLabel4.Image = "rbxasset://textures/ui/DPadSheet.png";
    ImageLabel4.ImageRectOffset = Vector2_new_ret6;
    ImageLabel4.ImageRectSize = Vector2_new_ret2;
    ImageLabel4.BackgroundTransparency = 1;
    ImageLabel4.Size = UDim2_new_ret3;
    ImageLabel4.Position = UDim2_new_ret7;
    ImageLabel4.Parent = u2;
    local UDim2_new_ret8 = UDim2.new(0.5, -32, 0.5, -32);
    local Vector2_new_ret7 = Vector2.new(129, 0);
    local ImageLabel5 = Instance.new("ImageLabel");
    ImageLabel5.Name = "JumpButton";
    ImageLabel5.Image = "rbxasset://textures/ui/DPadSheet.png";
    ImageLabel5.ImageRectOffset = Vector2_new_ret7;
    ImageLabel5.ImageRectSize = Vector2_new_ret2;
    ImageLabel5.BackgroundTransparency = 1;
    ImageLabel5.Size = UDim2_new_ret3;
    ImageLabel5.Position = UDim2_new_ret8;
    ImageLabel5.Parent = u2;
    local UDim2_new_ret9 = UDim2.new(0, 35, 0, 35);
    local Vector2_new_ret8 = Vector2.new(129, 258);
    local ImageLabel6 = Instance.new("ImageLabel");
    ImageLabel6.Name = "ForwardLeftButton";
    ImageLabel6.Image = "rbxasset://textures/ui/DPadSheet.png";
    ImageLabel6.ImageRectOffset = Vector2_new_ret8;
    ImageLabel6.ImageRectSize = Vector2_new_ret;
    ImageLabel6.BackgroundTransparency = 1;
    ImageLabel6.Size = UDim2_new_ret2;
    ImageLabel6.Position = UDim2_new_ret9;
    ImageLabel6.Parent = u2;
    local UDim2_new_ret10 = UDim2.new(1, -55, 0, 35);
    local Vector2_new_ret9 = Vector2.new(176, 258);
    local ImageLabel7 = Instance.new("ImageLabel");
    ImageLabel7.Name = "ForwardRightButton";
    ImageLabel7.Image = "rbxasset://textures/ui/DPadSheet.png";
    ImageLabel7.ImageRectOffset = Vector2_new_ret9;
    ImageLabel7.ImageRectSize = Vector2_new_ret;
    ImageLabel7.BackgroundTransparency = 1;
    ImageLabel7.Size = UDim2_new_ret2;
    ImageLabel7.Position = UDim2_new_ret10;
    ImageLabel7.Parent = u2;
    ImageLabel6.Visible = false;
    ImageLabel7.Visible = false;
    ImageLabel5.InputBegan:connect(function(p15) -- Line: 104
        -- upvalues: script_Parent (ref)
        script_Parent:DoJump();
    end);
    local u16 = Vector3.new(0, 0, 0);

    local function normalizeDirection(p17) -- Line: 109
        -- upvalues: ImageLabel5 (copy), u2 (ref), math_atan2 (ref), math_floor (ref), u16 (ref), u5 (ref), ImageLabel6 (copy), ImageLabel7 (copy)
        local v18 = ImageLabel5.AbsoluteSize.x / 2;
        local Vector2_new_ret10 = Vector2.new(u2.AbsolutePosition.x + u2.AbsoluteSize.x / 2, u2.AbsolutePosition.y + u2.AbsoluteSize.y / 2);
        local Vector2_new_ret11 = Vector2.new(p17.x - Vector2_new_ret10.x, p17.y - Vector2_new_ret10.y);

        if v18 < Vector2_new_ret11.magnitude then
            u16 = u5[math_floor(math_atan2(Vector2_new_ret11.y, Vector2_new_ret11.x) * 8 / 6.283185307179586 + 8.5) % 8 + 1];
        end;

        if not ImageLabel6.Visible and u16 == u5[7] then
            ImageLabel6.Visible = true;
            ImageLabel7.Visible = true;
        end;
    end;

    u2.InputBegan:connect(function(p19) -- Line: 126
        -- upvalues: u3 (ref), script_Parent (ref), u16 (ref), normalizeDirection (copy)
        if u3 or p19.UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        script_Parent:AddToPlayerMovement(-u16);
        u3 = p19;
        normalizeDirection(u3.Position);
        script_Parent:AddToPlayerMovement(u16);
    end);
    u2.InputChanged:connect(function(p20) -- Line: 139
        -- upvalues: u3 (ref), script_Parent (ref), u16 (ref), normalizeDirection (copy)
        if p20 == u3 then
            script_Parent:AddToPlayerMovement(-u16);
            normalizeDirection(u3.Position);
            script_Parent:AddToPlayerMovement(u16);
            script_Parent:SetIsJumping(false);
        end;
    end);

    u4 = function() -- Line: 148
        -- upvalues: u3 (ref), ImageLabel6 (copy), ImageLabel7 (copy), script_Parent (ref), u16 (ref)
        u3 = nil;
        ImageLabel6.Visible = false;
        ImageLabel7.Visible = false;
        script_Parent:AddToPlayerMovement(-u16);
        u16 = Vector3.new(0, 0, 0);
    end;

    u2.InputEnded:connect(function(p21) -- Line: 157
        -- upvalues: u3 (ref), u4 (ref)
        if p21 == u3 then
            u4();
        end;
    end);
    GuiService.MenuOpened:connect(function() -- Line: 163
        -- upvalues: u3 (ref), u4 (ref)
        if u3 then
            u4();
        end;
    end);
    u2.Parent = p14;
end;

return v1;