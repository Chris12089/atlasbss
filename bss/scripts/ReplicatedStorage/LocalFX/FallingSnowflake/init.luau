-- Decompiled with Potassium's decompiler.

game:GetService("TweenService");
game:GetService("Debris");
require(game.ReplicatedStorage.SoundTools);
local u1 = {
    FALL_DUR = 5,
    COLLECTIBLE_DUR = 3
};
local u2 = nil;
local u3 = nil;
local u4 = nil;

function u1.Init() -- Line: 18
    -- upvalues: u3 (ref), u2 (ref), u4 (ref), u1 (copy)
    if u3 then
        return;
    end;

    if not u2 then
        u2 = Instance.new("Folder");
        u2.Name = "Snowflakes";
        u2.Parent = workspace.Particles;
    end;

    u3 = {};
    u4 = game:GetService("RunService").RenderStepped:Connect(function(p5) -- Line: 33
        -- upvalues: u3 (ref), u1 (ref), u4 (ref)
        local v6 = {};

        for _, v in ipairs(u3) do
            local v7 = tick() - v.Start;

            if v7 < u1.FALL_DUR then
                local v8 = v.PosStart:Lerp(v.Pos, v7 / u1.FALL_DUR);
                v.Part.CFrame = CFrame.new(v8);
                local v9 = math.cos(v7 * 6) * 0.3;
                v.Icon.Position = UDim2.new(v9 + 0.5, 0, 0.5, 0);
                table.insert(v6, v);
            else
                v.Part:Destroy();
            end;
        end;

        if #v6 > 0 then
            u3 = v6;

            return;
        end;

        u4:Disconnect();
        u4 = nil;
        u3 = nil;
    end);
end;

function u1.Run(p10) -- Line: 90
    -- upvalues: u1 (copy), u2 (ref), u3 (ref)
    u1.Init();
    local Pos = p10.Pos;
    local v11 = Pos + Vector3.new(0, 100, 0);
    local v12 = {
        Part = nil,
        Start = tick(),
        PosStart = v11,
        Pos = Pos
    };
    local v13 = script.SnowflakePart:Clone();
    v13.CFrame = CFrame.new(v11);
    v13.Parent = u2;
    v12.Part = v13;
    v12.Icon = v13.Attachment.BillboardGui.ImageLabel;
    table.insert(u3, v12);
end;

return u1;