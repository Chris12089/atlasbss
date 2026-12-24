-- Decompiled with Potassium's decompiler.

local u1 = {};
local DBGlyph = require(script.Parent.DBGlyph);
local u2 = { "?", "~", "{", "&", "*" };
local u3 = {};
local u4 = nil;
u1.Solved = false;

function u1.InitializeGlyphs() -- Line: 19
    -- upvalues: DBGlyph (copy), u2 (copy), u3 (ref), u1 (copy)
    local v5 = DBGlyph.New({
        ID = 1,
        FieldID = 1,
        X = 1,
        Y = 20,
        CharCycle = u2
    });
    v5:DrawCharStamp(" ");
    local v6 = DBGlyph.New({
        ID = 2,
        FieldID = 3,
        X = 2,
        Y = 2,
        CharCycle = u2
    });
    v6:DrawCharStamp(" ");
    local v7 = DBGlyph.New({
        ID = 3,
        FieldID = 5,
        X = 18,
        Y = 18,
        CharCycle = u2
    });
    v7:DrawCharStamp(" ");
    u3 = { v5, v6, v7 };
    require(game.ReplicatedStorage.Collectors.LocalCollect).AddCallback(u1.PlayerCollect);
end;

function u1.PlayerCollect() -- Line: 65
    -- upvalues: u1 (copy), u3 (ref)
    if u1.Solved then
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
    local v8 = false;

    for _, v in ipairs(u3) do
        if v:ContainsPoint(Position) then
            v:IncCharIndex();
            v8 = true;
            break;
        end;
    end;

    if v8 and u1.CheckPassword() then
        u1.Complete();
    end;
end;

function u1.CheckPassword() -- Line: 108
    -- upvalues: u1 (copy), u3 (ref)
    if u1.Solved then
        return false;
    end;

    local LocalUserPassword = u1.GetLocalUserPassword();

    for i, v in ipairs(u3) do
        if v.Char ~= string.sub(LocalUserPassword, i, i) then
            return false;
        end;
    end;

    return true;
end;

function u1.Complete() -- Line: 127
    -- upvalues: u1 (copy), u3 (ref)
    if u1.Solved then
        return;
    end;

    u1.Solved = true;
    require(game.ReplicatedStorage.Collectors.LocalCollect).RemoveCallback(u1.PlayerCollect);
    task.spawn(function() -- Line: 192
        -- upvalues: u3 (ref)
        require(script.Parent):GetScene():PlaySound("GB");
        task.wait(0.5);

        for _, v in ipairs(u3) do
            v:SetChar("☺");
        end;

        task.wait(0.5);

        for i = 1, 6 do
            local v9 = (i - 1) % 2 == 0 and " " or "☺";
            local _ = i;

            for _, v in ipairs(u3) do
                v:SetChar(v9);
            end;

            task.wait(0.2);
        end;

        task.wait(0.3);

        for _, v in ipairs(u3) do
            v:SetChar(" ");
        end;

        require(script.Parent).InitStep(5);
    end);
end;

function u1.GetLocalUserPassword() -- Line: 236
    -- upvalues: u4 (ref), u1 (copy)
    if u4 then
        return u4;
    end;

    local LocalPlayer = game:GetService("Players").LocalPlayer;
    u4 = u1.UserIDToPassword(LocalPlayer.UserId);

    return u4;
end;

function u1.UserIDToPassword(p10) -- Line: 247
    return "&~*";
end;

return u1;