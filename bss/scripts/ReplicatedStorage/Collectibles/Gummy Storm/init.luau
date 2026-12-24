-- Decompiled with Potassium's decompiler.

local v1 = {};
local Icon = script:WaitForChild("Icon");
local Texture = Icon.Texture;
local Color3 = Icon.Color3;

function v1.Validate(p2) -- Line: 10
    return p2.Type == "Gummy Storm";
end;

function v1.Sound(p3) -- Line: 16
    return script.Sound:Clone();
end;

function v1.Effect(u4, p5) -- Line: 22
    task.spawn(function() -- Line: 30
        -- upvalues: u4 (copy)
        task.wait();
        require(game.ServerStorage.FlowerGoo).GummyStorm(u4.Pos - Vector3.new(0, 2, 0), 6, 6, 16, 0.075);
    end);
end;

function v1.Description(p6) -- Line: 41
    return "";
end;

function v1.Visuals(p7) -- Line: 47
    -- upvalues: Texture (copy), Color3 (copy)
    return script.BombColor.Value, Texture, Color3;
end;

return v1;