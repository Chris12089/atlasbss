-- Decompiled with Potassium's decompiler.

local table_create_ret = table.create(68);

for i = 0, 68 do
    table_create_ret[i] = 2 ^ i;
    local _ = i;
end;

return table_create_ret;