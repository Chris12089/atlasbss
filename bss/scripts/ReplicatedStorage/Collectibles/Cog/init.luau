-- Decompiled with Potassium's decompiler.

local v1 = {};
local Icon = script:WaitForChild("Icon");
local _ = Icon.Texture;
local _ = Icon.Color3;

function v1.Validate(p2) -- Line: 10
    return p2.Type == "Cog";
end;

function v1.Sound(p3) -- Line: 14
    return script.Sound:Clone();
end;

function v1.Effect(p4, p5) -- Line: 20
    require(game.ServerStorage.CogGame).PlayerCollect(p5.Player);
end;

function v1.Description(p6) -- Line: 33
    return "";
end;

function v1.Visuals(p7) -- Line: 39
    return Color3.fromRGB(27, 211, 52), "rbxassetid://183390139", Color3.fromRGB(14, 109, 30);
end;

return v1;