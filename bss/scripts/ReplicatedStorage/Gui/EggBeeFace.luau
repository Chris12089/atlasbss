-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {
    Mythic = 0.55
};
local Color3_fromRGB_ret = Color3.fromRGB(27, 42, 53);
local Color3_fromRGB_ret2 = Color3.fromRGB(241, 241, 241);
local u3 = {
    Common = "Basic",
    Rare = "Silver",
    Epic = "Gold",
    Legendary = "Diamond",
    Mythic = "Mythic",
    Event = "Basic"
};

local function isDark(p4) -- Line: 124
    return 0.299 * p4.R + 0.587 * p4.G + 0.114 * p4.B <= 0.27;
end;

local function scaleAbove(p5) -- Line: 132
    local v6 = 1;

    while p5 and p5:IsA("GuiBase2d") do
        local v7 = p5:FindFirstChildOfClass("UIScale");

        if v7 then
            v6 = v6 * v7.Scale;
        end;

        p5 = p5.Parent;
    end;

    return v6;
end;

function u1.GetBee(p8) -- Line: 146
    local EggTypes = require(game.ReplicatedStorage.EggTypes);
    local BeeTypes = require(game.ReplicatedStorage.BeeTypes);

    if type(p8) ~= "string" or not EggTypes.Exists(p8) then
        return nil;
    end;

    local v9 = EggTypes.Get(p8);

    if not (v9 and v9.BeeType) then
        return nil;
    end;

    local Type = BeeTypes:GetType(v9.BeeType);

    if not Type then
        return nil;
    end;

    local v10;

    if v9.TraitRates == nil then
        v10 = false;
    else
        v10 = v9.TraitRates.Gifted == 1;
    end;

    return v9.BeeType, v10, Type, v9.Transform and true or false;
end;

local function pictureBehind(p11) -- Line: 176
    -- upvalues: u1 (copy), u3 (copy)
    local EggTypes = require(game.ReplicatedStorage.EggTypes);
    local Bee, v12, v13, v14 = u1.GetBee(p11);

    if not Bee then
        return nil;
    end;

    local v15 = EggTypes.Get(v14 and "RoyalJelly" or "Basic");

    if EggTypes.Get(p11).Icon ~= v15.Icon then
        return nil;
    end;

    local v16 = nil;
    local v17;

    if v14 then
        v17 = v12 and "StarJelly" or v16;
    else
        v17 = v12 and "Star" or u3[v13.Rarity];
    end;

    if v17 and EggTypes.Exists(v17) then
        return v17;
    end;

    return nil;
end;

function u1.GetPicture(p18) -- Line: 207
    -- upvalues: pictureBehind (copy)
    local v19 = pictureBehind(p18);

    if v19 then
        return v19 == "Star" and "rbxassetid://77935131615532" or require(game.ReplicatedStorage.EggTypes).Get(v19).Icon;
    end;

    return nil;
end;

function u1.Remove(p20) -- Line: 223
    if p20 then
        p20 = p20:FindFirstChild("BeeFace");
    end;

    if p20 then
        p20:Destroy();
    end;
end;

function u1.Attach(u21, u22, u23) -- Line: 234
    -- upvalues: u1 (copy), pictureBehind (copy), u2 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), scaleAbove (copy)
    local u24 = nil;
    local success, result = pcall(function() -- Line: 247
        -- upvalues: u1 (ref), u21 (copy), u22 (copy), pictureBehind (ref), u2 (ref), u23 (copy), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret (ref), scaleAbove (ref), u24 (ref)
        u1.Remove(u21);
        local Bee, v25, v26, v27 = u1.GetBee(u22);

        if not Bee then
            return;
        end;

        local Face = require(game.ReplicatedStorage.Gui.BeeFaceGui).GetFace(Bee);
        Face.Name = "BeeFace";

        if v25 and (v26.GiftedFaceColor and v26.GiftedBodyColor) then
            Face.ImageColor3 = v26.GiftedFaceColor;
            Face.BackgroundColor3 = v26.GiftedBodyColor;
        end;

        Face.AnchorPoint = Vector2.new(0.5, 0.5);

        if v27 then
            Face.Position = UDim2.fromScale(0.51, 0.672);
        else
            local v28 = pictureBehind(u22);
            Face.Position = UDim2.fromScale(0.495, v28 and u2[v28] or 0.62);
        end;

        Face.SizeConstraint = Enum.SizeConstraint.RelativeXX;
        Face.Size = UDim2.fromScale(0.44, 0.44);
        Face.ZIndex = u23 or u21.ZIndex;
        local v29 = Face:FindFirstChildOfClass("UICorner");

        if v29 then
            v29.CornerRadius = UDim.new(0.1, 0);
        end;

        local UIStroke = Instance.new("UIStroke");
        UIStroke.Name = "Border";
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
        local BackgroundColor3 = Face.BackgroundColor3;
        UIStroke.Color = 0.299 * BackgroundColor3.R + 0.587 * BackgroundColor3.G + 0.114 * BackgroundColor3.B <= 0.27 and Color3_fromRGB_ret2 or Color3_fromRGB_ret;
        UIStroke.Parent = Face;

        local function sizeBorder() -- Line: 292
            -- upvalues: Face (copy), scaleAbove (ref), UIStroke (copy)
            local v30 = Face.AbsoluteSize.X / 0.44;
            local v31 = scaleAbove(Face);
            local v32 = v30 / math.max(0.001, v31);
            UIStroke.Thickness = math.max(1, v32 * 0.042);
        end;

        Face:GetPropertyChangedSignal("AbsoluteSize"):Connect(sizeBorder);

        local function follow() -- Line: 300
            -- upvalues: Face (copy), u21 (ref), UIStroke (copy)
            Face.ImageTransparency = u21.ImageTransparency;
            Face.BackgroundTransparency = u21.ImageTransparency;
            UIStroke.Transparency = u21.ImageTransparency;
        end;

        local u33 = u21:GetPropertyChangedSignal("ImageTransparency"):Connect(follow);
        Face.Destroying:Connect(function() -- Line: 306
            -- upvalues: u33 (copy)
            u33:Disconnect();
        end);
        Face.ImageTransparency = u21.ImageTransparency;
        Face.BackgroundTransparency = u21.ImageTransparency;
        UIStroke.Transparency = u21.ImageTransparency;
        Face.Parent = u21;
        local v34 = Face.AbsoluteSize.X / 0.44;
        local v35 = scaleAbove(Face);
        local v36 = v34 / math.max(0.001, v35) * 0.042;
        UIStroke.Thickness = math.max(1, v36);
        u24 = Face;
        local Picture = u1.GetPicture(u22);

        if Picture then
            u21.Image = Picture;
        end;
    end);

    if not success then
        warn("EggBeeFace could not put a face on " .. tostring(u22) .. ": " .. tostring(result));
    end;

    return u24;
end;

function u1.AttachForItem(p37, p38, p39) -- Line: 334
    -- upvalues: u1 (copy)
    if type(p38) == "table" and p38.Category == "Eggs" then
        return u1.Attach(p37, p38.Type, p39);
    end;

    pcall(u1.Remove, p37);

    return nil;
end;

return u1;