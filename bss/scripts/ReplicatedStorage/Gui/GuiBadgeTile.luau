-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local GuiTile = require(script.Parent.GuiTile);
setmetatable(u1, GuiTile);
local Badges = require(game.ReplicatedStorage.Badges);

function u1.new(p2) -- Line: 20
    -- upvalues: GuiTile (copy), u1 (copy)
    local v3 = p2 or {};
    local v4 = GuiTile.new(v3);
    setmetatable(v4, u1);
    local _ = v3.BadgeSet or "Dandelion";
    local _ = v3.BadgeTier or 1;
    local Content = v4:GetContent();
    local ObjImage = Content:FindFirstChild("ObjImage");
    ObjImage.ImageColor3 = Color3.fromRGB(255, 255, 255);
    ObjImage.Size = UDim2.new(1, 0, 1, 0);
    ObjImage.Name = "ObjSubject";
    v4.ObjSubject = ObjImage;
    local v5 = ObjImage:Clone();
    v5.Name = "ObjRim";
    v5.Parent = Content;
    v4.ObjRim = v5;
    v4:GetBorder().ImageTransparency = 1;
    v4:GetCard().ImageTransparency = 1;
    v4.Connections = nil;

    return v4;
end;

function u1.SetBadge(p6, u7, u8) -- Line: 68
    -- upvalues: Badges (copy)
    if u7 == p6.BadgeSet and u8 == p6.BadgeTier then
        return;
    end;

    p6.BadgeSet = u7;
    p6.BadgeTier = u8;
    local Images, v9 = Badges.GetImages(u7, u8);

    if Images then
        p6.ObjRim.Image = Images;
    end;

    if v9 then
        p6.ObjSubject.Image = v9;
    end;

    local Name = Badges.GetName(u7, u8 + 1);
    local ClientStatTools = require(game.ReplicatedStorage.ClientStatTools);

    local function v10() -- Line: 89
        -- upvalues: ClientStatTools (copy), u7 (copy), u8 (copy), Name (copy)
        if ClientStatTools.HasBadge(u7, u8) then
            return " You have the " .. Name .. "! (+1 Chance)";
        end;

        return " You don\'t have the " .. Name;
    end;

    p6.Button.Visible = true;

    if p6.Connections then
        for _, v in ipairs(p6.Connections) do
            v:Disconnect();
        end;
    end;

    p6.Connections = require(game.ReplicatedStorage.Gui.MouseoverBox).Register(p6.Button, v10);
end;

function u1.ShowInactive(p11, p12) -- Line: 119
    local v13 = p12 or Color3.fromRGB(100, 100, 100);
    p11.ObjSubject.ImageColor3 = v13;
    p11.ObjRim.ImageColor3 = v13;
end;

function u1.ShowActive(p14) -- Line: 130
    local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
    p14.ObjSubject.ImageColor3 = Color3_fromRGB_ret;
    p14.ObjRim.ImageColor3 = Color3_fromRGB_ret;
end;

function u1.Destroy(p15) -- Line: 142
    -- upvalues: GuiTile (copy)
    if p15.Connections then
        for _, v in ipairs(p15.Connections) do
            v:Disconnect();
        end;

        p15.Connections = nil;
    end;

    GuiTile.Destroy(p15);
end;

return u1;