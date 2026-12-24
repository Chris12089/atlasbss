-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {};
local TweenInfo_new_ret = TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out, 0, false, 0.2);
local TweenInfo_new_ret2 = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);

function u2.Spawn(p3) -- Line: 32
    -- upvalues: u1 (copy), u2 (copy), TweenInfo_new_ret (copy)
    local Part = p3.Part;

    if u1[Part] then
        u2.Destroy(p3);
    end;

    local v4 = script.EggMesh:Clone();

    if p3.Texture then
        v4.TextureID = p3.Texture;
    end;

    v4.Size = Vector3.new(5.31, 6.34, 5.383) * (Part.Size.Y / 2.9609999656677246);
    v4.Position = Vector3.new(Part.Position.X, Part.Position.Y - Part.Size.Y * 0.5 + v4.Size.Y * 0.5, Part.Position.Z);
    v4.Parent = Part;
    v4.Transparency = 1;
    game:GetService("TweenService"):Create(v4, TweenInfo_new_ret, {
        Transparency = 0
    }):Play();
    local Weld = Instance.new("Weld");
    Weld.Name = "ShellWeld";
    Weld.Part0 = Part;
    Weld.Part1 = v4;
    Weld.C0 = Part.CFrame:inverse();
    Weld.C1 = v4.CFrame:inverse();
    Weld.Parent = v4;
    u1[Part] = v4;
end;

function u2.Destroy(p5) -- Line: 96
    -- upvalues: u1 (copy), TweenInfo_new_ret2 (copy)
    local Part = p5.Part;
    local v6 = u1[Part];

    if not v6 then
        return;
    end;

    u1[Part] = nil;
    v6.ShellWeld:Destroy();
    local LookVector = Part.CFrame.LookVector;
    local Unit = Vector3.new(LookVector.X, 0, LookVector.Z).Unit;
    v6.Velocity = Vector3.new(Unit.X * -20, 75, Unit.Z * -20);
    game:GetService("TweenService"):Create(v6, TweenInfo_new_ret2, {
        Transparency = 1
    }):Play();
end;

return function(p7) -- Line: 126, Name: run
    -- upvalues: u2 (copy)
    local v8 = u2[p7.Action];

    if not v8 then
        return;
    end;

    v8(p7);
end;