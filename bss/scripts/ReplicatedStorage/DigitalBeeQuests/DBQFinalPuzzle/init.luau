-- Decompiled with Potassium's decompiler.

local u1 = {};
local DBGlyph = require(script.Parent.DBGlyph);
local u2 = { "Sunflower Field", "Mushroom Field", "Clover Field", "Dandelion Field" };
local u3 = { "?", "~", "{", "&", "*" };
local u4 = {
    ["Sunflower Field"] = 1,
    ["Mushroom Field"] = 3,
    ["Clover Field"] = 5,
    ["Dandelion Field"] = 2
};
local u5 = {
    ["Sunflower Field"] = { 11, 2 },
    ["Mushroom Field"] = { 20, 14 },
    ["Clover Field"] = { 9, 2 },
    ["Dandelion Field"] = { 27, 9 }
};
local u6 = {};
local u7 = {};
local u8 = {};
local u9 = nil;
local u10 = nil;
u1.Solved = false;

function u1.InitializeGlyphs() -- Line: 37
    -- upvalues: u1 (copy), u5 (copy), DBGlyph (copy), u4 (copy), u6 (copy), u8 (copy), u3 (copy), u7 (copy)
    local LocalUserPassword, v11 = u1.GetLocalUserPassword();

    for i, v in ipairs(v11) do
        local string_sub_ret = string.sub(LocalUserPassword, i, i);
        local v12 = u5[v];
        local v13 = DBGlyph.New({
            ID = i,
            FieldID = u4[v],
            CharCycle = { string_sub_ret },
            X = v12[1],
            Y = v12[2]
        });
        v13:DrawCharStamp(" ");
        table.insert(u6, v13);
        table.insert(u8, v13);
    end;

    for i = 1, 4 do
        local v14 = DBGlyph.New({
            FieldID = 4,
            Y = 5,
            ID = i,
            CharCycle = u3,
            X = (i - 1) * 9 + 5
        });
        v14.InputGlyph = true;
        v14:DrawCharStamp(" ");
        table.insert(u7, v14);
        table.insert(u8, v14);
        local _ = i;
    end;

    require(game.ReplicatedStorage.Collectors.LocalCollect).AddCallback(u1.PlayerCollect);
end;

function u1.PlayerCollect() -- Line: 91
    -- upvalues: u1 (copy), u8 (copy)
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
    local v15 = false;

    for _, v in ipairs(u8) do
        if v:ContainsPoint(Position) then
            v:IncCharIndex();
            v15 = v.InputGlyph and true or v15;
            break;
        end;
    end;

    if v15 and u1.CheckPassword() then
        u1.Complete();
    end;
end;

function u1.CheckPassword() -- Line: 135
    -- upvalues: u1 (copy), u7 (copy)
    if u1.Solved then
        return false;
    end;

    local LocalUserPassword = u1.GetLocalUserPassword();

    for i, v in ipairs(u7) do
        if v.Char ~= string.sub(LocalUserPassword, i, i) then
            return false;
        end;
    end;

    return true;
end;

function u1.Complete() -- Line: 154
    -- upvalues: u1 (copy), u7 (copy), u8 (copy)
    if u1.Solved then
        return;
    end;

    u1.Solved = true;
    require(game.ReplicatedStorage.Collectors.LocalCollect).RemoveCallback(u1.PlayerCollect);
    task.spawn(function() -- Line: 164
        -- upvalues: u7 (ref), u1 (ref), u8 (ref)
        require(script.Parent):GetScene():PlaySound("GB");
        task.wait(0.5);

        for _, v in ipairs(u7) do
            v:SetChar("☺");
            task.wait(0.25);
        end;

        task.wait(0.25);
        local v16 = " ";

        for i = 1, 8 do
            local _ = i;

            for _, v in ipairs(u7) do
                v:SetChar(v16);
                task.wait(0.03333333333333333);
            end;

            if v16 == " " then
                v16 = "☺";
            else
                v16 = " ";
            end;
        end;

        task.wait(0.5);
        u1.Solved = true;

        for _, v in ipairs(u8) do
            v:SetChar(" ");
        end;

        require(script.Parent).InitStep(7);
    end);
end;

function u1.GetLocalUserPassword() -- Line: 211
    -- upvalues: u9 (ref), u10 (ref), u1 (copy)
    if u9 then
        return u9, u10;
    end;

    local LocalPlayer = game:GetService("Players").LocalPlayer;
    local v17, v18 = u1.UserIDToPassword(LocalPlayer.UserId);
    u9 = v17;
    u10 = v18;

    return u9, u10;
end;

function u1.UserIDToPassword(p19) -- Line: 222
    -- upvalues: u3 (copy), u2 (copy)
    local bit32_lrotate_ret = bit32.lrotate(p19, 4);
    local v20 = (bit32.bxor(bit32_lrotate_ret, 16843009) + 1) * (1 + p19) % 4294967296;
    local Random_new_ret = Random.new(v20);
    local v21 = {};

    for _, v in ipairs(u3) do
        table.insert(v21, v);
    end;

    local v22 = "";

    for i = 1, 4 do
        local v23 = Random_new_ret:NextInteger(1, #v21);
        v22 = v22 .. v21[v23];
        table.remove(v21, v23);
        local _ = i;
    end;

    local v24 = {};

    for _, v in ipairs(u2) do
        table.insert(v24, v);
    end;

    local v25 = {};

    for i = 1, 4 do
        local v26 = Random_new_ret:NextInteger(1, #v24);
        table.insert(v25, v24[v26]);
        table.remove(v24, v26);
        local _ = i;
    end;

    return v22, v25;
end;

return u1;