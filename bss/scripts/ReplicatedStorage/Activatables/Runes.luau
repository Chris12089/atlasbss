-- Decompiled with Potassium's decompiler.

local u1 = 0;
local u2 = false;
local u3 = nil;
local u4 = nil;

local function ask(u5, ...) -- Line: 36
    -- upvalues: u2 (ref), u3 (ref), u1 (ref)
    if u2 then
        return false;
    end;

    local table_pack_ret = table.pack(pcall(function(...) -- Line: 42
        -- upvalues: u3 (ref), u5 (copy)
        if not u3 then
            u3 = require(game.ReplicatedStorage.LocalRunes);
        end;

        return u3[u5](...);
    end, ...));

    if table_pack_ret[1] then
        return true, table.unpack(table_pack_ret, 2, table_pack_ret.n);
    end;

    u1 = u1 + 1;
    u2 = u1 >= 5;
    warn("Runes: the button at a Rune failed" .. (u2 and ", and is switched off for this visit: " or ": ") .. tostring(table_pack_ret[2]));

    return false;
end;

return {
    Search = function(p6) -- Line: 67, Name: Search
        -- upvalues: ask (copy), u4 (ref)
        local v7, v8 = ask("FindRune", p6);

        if v7 and v8 then
            return v8;
        end;

        u4 = nil;

        return nil;
    end,

    ButtonText = function(p9, p10) -- Line: 79, Name: ButtonText
        -- upvalues: ask (copy), u4 (ref)
        local v11, v12, v13, v14 = ask("GetButtonText", p9, p10);

        if not v11 or type(v12) ~= "string" then
            u4 = nil;

            return "";
        end;

        local string_gsub_ret = string.gsub(v12, "[%d:]+s?", "");
        local v15 = string_gsub_ret == u4;
        u4 = string_gsub_ret;

        return v12, v13, v14, v15;
    end,

    ButtonEffect = function(p16, p17) -- Line: 96, Name: ButtonEffect
        -- upvalues: ask (copy)
        ask("Press", p16, p17);
    end
};