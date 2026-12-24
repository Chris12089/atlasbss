-- Decompiled with Potassium's decompiler.

local v1 = {};
local NumBits = require(game.ReplicatedStorage.Utils.NumBits);

function v1.Make(p2, p3, u4) -- Line: 23
    -- upvalues: NumBits (copy)
    local u5 = p3 or table.create(#p2, 0);
    local u6 = {};

    for i, v in ipairs(p2) do
        local v7 = i;
        local v8 = 0;

        for _, v2 in ipairs(v) do
            u6[v2.Name] = {
                Num = v7,
                Bit = v8,
                Size = v2.Size
            };
            v8 = v8 + v2.Size;
        end;

        if v8 > 53 then
            error("NumBitArray has number that tries to pack more than " .. 53 .. " bits");
        end;
    end;

    setmetatable(u5, {
        __index = function(p9, p10) -- Line: 59, Name: __index
            -- upvalues: u6 (copy), NumBits (ref), u5 (copy)
            local v11 = u6[p10];

            if v11 then
                return NumBits.Unpack(u5[v11.Num], v11.Bit, v11.Size);
            end;

            return rawget(p9, p10);
        end,

        __newindex = function(p12, p13, p14) -- Line: 68, Name: __newindex
            -- upvalues: u6 (copy), u5 (copy), NumBits (ref)
            local v15 = u6[p13];

            if v15 then
                u5[v15.Num] = NumBits.Pack(u5[v15.Num], p14, v15.Bit, v15.Size);

                return;
            end;

            rawset(p12, p13, p14);
        end
    });

    if u4 then
        local u16 = getmetatable(u5);
        setmetatable(u5, {
            __index = function(p17, p18) -- Line: 88, Name: __index
                -- upvalues: u16 (copy), u5 (copy), u4 (copy)
                local v19 = u16.__index(u5, p18);

                if v19 == nil then
                    return u4[p18] or rawget(p17, p18);
                end;

                return v19;
            end,

            __newindex = u16.__newindex
        });
    end;

    return u5;
end;

return v1;