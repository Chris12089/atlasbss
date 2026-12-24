-- Decompiled with Potassium's decompiler.

local u1 = {};
local script_DBQCharStamps = require(script.DBQCharStamps);
local u2 = { "?", "~", "{", "&", "*" };
local u3 = nil;
local u4 = false;
u1.Solved = false;
local u5 = {};
local u26 = {
    GetCharIndex = function(p6) -- Line: 43, Name: GetCharIndex
        -- upvalues: u2 (copy)
        local Char = p6.Char;
        local v7 = nil;

        if Char == " " then
            v7 = 1;
        else
            for i, v in ipairs(u2) do
                if v == Char then
                    v7 = i;
                    break;
                end;
            end;

            if not v7 then
                v7 = 1;
            end;
        end;

        p6.CharIndex = v7;

        return v7;
    end,

    ClearCharStamp = function(p8, p9) -- Line: 63, Name: ClearCharStamp
        -- upvalues: script_DBQCharStamps (copy)
        local v10 = script_DBQCharStamps[p9 or p8.Char];
        local Flowers = p8.Flowers;
        local Color3_new_ret = Color3.new(1, 1, 1);

        for i, v in ipairs(v10) do
            local v11 = i;

            for i2, v2 in ipairs(v) do
                if v2 == "X" then
                    local v12 = Flowers[v11][i2];
                    v12.Color = p8.FlowerPartColor;
                    v12.TopTexture.Color3 = Color3_new_ret;
                end;
            end;
        end;
    end,

    DrawCharStamp = function(p13, p14) -- Line: 91, Name: DrawCharStamp
        -- upvalues: script_DBQCharStamps (copy)
        local v15 = script_DBQCharStamps[p14 or p13.Char];
        local Flowers = p13.Flowers;
        local Color3_new_ret = Color3.new(0, 0.1, 0);

        for i, v in ipairs(v15) do
            local v16 = i;

            for i2, v2 in ipairs(v) do
                if v2 == "X" then
                    local v17 = Flowers[v16][i2];
                    v17.Color = Color3_new_ret;
                    v17.TopTexture.Color3 = Color3.new(0, 0.2, 0);
                end;
            end;
        end;
    end,

    SetChar = function(p18, p19, p20) -- Line: 120, Name: SetChar
        if p18.Char == p19 then
            return;
        end;

        local Char = p18.Char;
        p18.Char = p19;

        if not p20 then
            p18:GetCharIndex();
        end;

        p18:ClearCharStamp(Char);
        p18:DrawCharStamp(p19);
    end,

    IncCharIndex = function(p21) -- Line: 139, Name: IncCharIndex
        -- upvalues: u2 (copy)
        local v22 = p21.CharIndex % #u2 + 1;
        local v23 = u2[v22];
        p21.CharIndex = v22;
        p21:SetChar(v23, true);
    end,

    ContainsPoint = function(p24, p25) -- Line: 151, Name: ContainsPoint
        local BoundingMin = p24.BoundingMin;
        local BoundingMax = p24.BoundingMax;

        if p25.Y < BoundingMin.Y or p25.Y > BoundingMax.Y then
            return false;
        end;

        if p25.X < BoundingMin.X or p25.X > BoundingMax.X then
            return false;
        end;

        return p25.Z >= BoundingMin.Z and p25.Z <= BoundingMax.Z;
    end
};

function u1.CheckPassword() -- Line: 163
    -- upvalues: u4 (ref), u3 (ref), u5 (copy)
    if u4 then
        return false;
    end;

    if not u3 then
        u3 = require(script.Parent).GetLocalPlayerPassword();
    end;

    for i, v in ipairs(u5) do
        if v.Char ~= string.sub(u3, i, i) then
            return false;
        end;
    end;

    return true;
end;

function u1.PlayerCollect() -- Line: 188
    -- upvalues: u4 (ref), u5 (copy), u1 (copy)
    if u4 then
        return;
    end;

    local LocalPlayer = game:GetService("Players").LocalPlayer;

    if not LocalPlayer then
        return;
    end;

    local Character = LocalPlayer.Character;

    if not Character then
        return;
    end;

    local PrimaryPartCFrame = Character:GetPrimaryPartCFrame();

    if not PrimaryPartCFrame then
        return;
    end;

    local Position = PrimaryPartCFrame.Position;
    local v27 = false;

    for _, v in ipairs(u5) do
        if v:ContainsPoint(Position) then
            v:IncCharIndex();
            v27 = true;
            break;
        end;
    end;

    if v27 and u1.CheckPassword() then
        u1.Complete();
    end;
end;

function u1.Complete() -- Line: 228
    -- upvalues: u4 (ref), u1 (copy), u5 (copy)
    if u4 then
        return;
    end;

    u4 = true;
    require(game.ReplicatedStorage.Collectors.LocalCollect).RemoveCallback(u1.PlayerCollect);
    task.spawn(function() -- Line: 238
        -- upvalues: u5 (ref), u1 (ref)
        require(script.Parent):GetScene():PlaySound("GB");
        task.wait(0.5);

        for _, v in ipairs(u5) do
            v:SetChar("☺");
            task.wait(0.25);
        end;

        task.wait(0.25);
        local v28 = " ";

        for i = 1, 8 do
            local _ = i;

            for _, v in ipairs(u5) do
                v:SetChar(v28);
                task.wait(0.03333333333333333);
            end;

            if v28 == " " then
                v28 = "☺";
            else
                v28 = " ";
            end;
        end;

        task.wait(0.5);
        u1.Solved = true;

        for _, v in ipairs(u5) do
            v:SetChar(" ");
        end;

        require(script.Parent).InitStep(3);
    end);
end;

function u1.InitializeGlyphs() -- Line: 288
    -- upvalues: u5 (copy), u26 (copy), u1 (copy)
    local Flowers = workspace:WaitForChild("Flowers");

    for i = 1, 4 do
        local v29 = {
            Y = 4,
            Char = " ",
            CharIndex = 0,
            ID = i,
            X = (i - 1) * 9 + 0
        };
        table.insert(u5, v29);
        local v30 = {};
        v29.Flowers = v30;
        local v31 = i;

        for i2 = 1, 8 do
            local v32 = {};
            v30[i2] = v32;
            local v33 = i2;

            for i3 = 1, 8 do
                local v34 = "FP2-" .. (v31 - 1) * 9 + 0 + (i3 - 1) .. "-" .. v33 + 4;
                local v35 = Flowers:FindFirstChild(v34);

                if not v35 then
                    print("could not find " .. v34);
                end;

                v32[i3] = v35;
                local _ = i3;
            end;
        end;

        local Position = v30[1][1].Position;
        local Position2 = v30[8][8].Position;
        local X = Position2.X;
        local Z = Position2.Z;
        local Y = Position.Y;
        v29.BoundingMin = Vector3.new(Position.X, Y - 10, Position.Z);
        v29.BoundingMax = Vector3.new(X, Y + 20, Z);
        v29.FlowerPartColor = v30[1][1].Color;

        for i2, v in pairs(u26) do
            v29[i2] = v;
        end;
    end;

    require(game.ReplicatedStorage.Collectors.LocalCollect).AddCallback(u1.PlayerCollect);
end;

function u1.Init(p36) -- Line: 368
end;

return u1;