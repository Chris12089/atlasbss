-- Decompiled with Potassium's decompiler.

local u1 = {
    VERSION = "0.1"
};
local u2 = 1;
u1.defaults = {
    depth_limit = false,
    show_nil = true,
    show_boolean = true,
    show_number = true,
    show_string = true,
    show_table = true,
    show_function = false,
    show_thread = false,
    show_userdata = false,
    show_metatable = false,
    show_all = false,
    use_tostring = false,
    filter_function = nil,
    object_cache = "local",
    indent_size = 2,
    level_width = 80,
    wrap_string = true,
    wrap_array = false,
    sort_keys = true
};
local u3 = {
    ["nil"] = 1,
    boolean = 2,
    number = 3,
    string = 4,
    table = 5,
    ["function"] = 6,
    thread = 7,
    userdata = 8
};
local u4 = {
    ["\7"] = "\\a",
    ["\8"] = "\\b",
    ["\f"] = "\\f",
    ["\n"] = "\\n",
    ["\r"] = "\\r",
    ["\t"] = "\\t",
    ["\11"] = "\\v",
    ["\\"] = "\\\\"
};

local function escape(p5) -- Line: 45
    -- upvalues: u4 (copy)
    local v6 = p5:gsub("([%c\\])", u4);
    local v7 = v6:find("\"");
    local v8 = v6:find("\'");

    if v7 and v8 then
        return v6:gsub("\"", "\\\""), "\"";
    end;

    if v8 then
        return v6, "\"";
    end;

    return v6, "\'";
end;

local function is_plain_key(p9) -- Line: 58
    local v10;

    if type(p9) == "string" then
        v10 = p9:match("^[%a_][%a%d_]*$");
    else
        v10 = false;
    end;

    return v10;
end;

local u11 = {
    table = true,
    ["function"] = true,
    thread = true,
    userdata = true
};

local function cache_apperance(p12, p13, p14) -- Line: 73
    -- upvalues: u3 (copy), u11 (copy), cache_apperance (copy)
    if not p13.visited_tables then
        p13.visited_tables = setmetatable({}, {
            __mode = "k"
        });
    end;

    local v15 = type(p12);

    if not ((u3[v15] or p14.show_table) and (not u3[v15] or p14["show_" .. v15])) then
        return;
    end;

    if u11[v15] or u3[v15] == nil then
        if not p13[v15] then
            p13[v15] = setmetatable({}, {
                __mode = "k"
            });
            p13[v15]._cnt = 0;
        end;

        if not p13[v15][p12] then
            p13[v15]._cnt = p13[v15]._cnt + 1;
            p13[v15][p12] = p13[v15]._cnt;
        end;
    end;

    if v15 == "table" or u3[v15] == nil then
        if p13.visited_tables[p12] == false then
            return;
        end;

        if p13.visited_tables[p12] ~= nil then
            p13.visited_tables[p12] = p13.visited_tables[p12] + 1;

            return;
        end;

        p13.visited_tables[p12] = 1;

        for i, v in pairs(p12) do
            cache_apperance(i, p13, p14);
            cache_apperance(v, p13, p14);
        end;

        local v16 = getmetatable(p12);

        if v16 and p14.show_metatable then
            cache_apperance(v16, p13, p14);
        end;
    end;
end;

local function str_natural_cmp(p17, p18) -- Line: 120
    while #p17 > 0 and #p18 > 0 do
        local v19, v20 = p17:find("%d+");
        local v21, v22 = p18:find("%d+");

        if not (v19 and v21) then
            return p17 < p18;
        end;

        local v23 = p17:sub(1, v19 - 1);
        local v24 = p18:sub(1, v21 - 1);

        if v23 ~= v24 then
            return v23 < v24;
        end;

        local v25 = tonumber(p17:sub(v19, v20));
        local v26 = tonumber(p18:sub(v21, v22));

        if v25 ~= v26 then
            return v25 < v26;
        end;

        p17 = p17:sub(v20 + 1);
        p18 = p18:sub(v22 + 1);
    end;

    return p17 < p18;
end;

local function cmp(p27, p28) -- Line: 144
    -- upvalues: str_natural_cmp (copy), u3 (copy)
    local v29 = type(p27);
    local v30 = type(p28);

    if v29 == "number" and v30 == "number" then
        return p27 < p28;
    end;

    if v29 == "string" and v30 == "string" then
        return str_natural_cmp(p27, p28);
    end;

    if v29 == v30 then
        return str_natural_cmp(tostring(p27), (tostring(p28)));
    end;

    return (u3[v29] or 9) < (u3[v30] or 9);
end;

local function make_option(p31) -- Line: 158
    -- upvalues: u1 (copy), u3 (copy)
    local v32 = p31 == nil and {} or p31;

    for i, v in pairs(u1.defaults) do
        if v32[i] == nil then
            v32[i] = v;
        end;

        if v32.show_all then
            for i2, _ in pairs(u3) do
                v32["show_" .. i2] = true;
            end;

            v32.show_metatable = true;
        end;
    end;

    return v32;
end;

function u1.setup(p33) -- Line: 177
    -- upvalues: u1 (copy), make_option (copy)
    u1.defaults = make_option(p33);
end;

function u1.pformat(p34, p35, p36) -- Line: 182
    -- upvalues: make_option (copy), u1 (copy), u4 (copy), u2 (ref), cmp (copy), cache_apperance (copy)
    local u37 = make_option(p35);
    local u38 = {};
    local u40 = p36 or function(p39) -- Line: 185, Name: default_printer
        -- upvalues: u38 (copy)
        table.insert(u38, p39);
    end;
    local v41 = nil;
    local u42;

    if u37.object_cache == "global" then
        u42 = u1._cache or {};
        u1._cache = nil;
    else
        u42 = u37.object_cache == "local" and {} or v41;
    end;

    local u43 = "";
    local u44 = {
        indent = "",
        len = 0
    };

    local function _(p45) -- Line: 206
        -- upvalues: u40 (ref), u43 (ref)
        u40(u43);
        u43 = p45;
    end;

    local function _indent(p46) -- Line: 211
        -- upvalues: u44 (copy)
        u44.indent = string.rep(" ", p46 + #u44.indent);
    end;

    local function _n(p47) -- Line: 215
        -- upvalues: u40 (ref), u43 (ref), u44 (copy)
        u40(u43);
        u43 = "\n";
        local indent = u44.indent;
        u40(u43);
        u43 = indent;

        if p47 then
            u44.indent = string.rep(" ", p47 + #u44.indent);
        end;

        u44.len = 0;

        return true;
    end;

    local function _p(p48, p49) -- Line: 225
        -- upvalues: u44 (copy), u37 (ref), u40 (ref), u43 (ref)
        u44.len = u44.len + #p48;

        if p49 or u44.len <= u37.level_width then
            u40(u43);
            u43 = p48;

            return;
        end;

        u40(u43);
        u43 = "\n";
        local indent = u44.indent;
        u40(u43);
        u43 = indent;
        u44.len = 0;
        u40(u43);
        u43 = p48;
        u44.len = #p48;
    end;

    local u50 = {};

    local function format(p51) -- Line: 237
        -- upvalues: u50 (copy), u37 (ref)
        local v52 = u50[type(p51)] or u50.table;

        return u37.filter_function and u37.filter_function(p51, nil, nil) and "" or v52(p51);
    end;

    local function tostring_formatter(p53) -- Line: 247
        return tostring(p53);
    end;

    local function number_formatter(p54) -- Line: 251
        return p54 == (1 / 0) and "[[math.huge]]" or tostring(p54);
    end;

    local function nop_formatter(p55) -- Line: 255
        return "";
    end;

    local function make_fixed_formatter(u56, p57) -- Line: 259
        -- upvalues: u42 (ref)
        return p57 and function(p58) -- Line: 261
            -- upvalues: u56 (copy), u42 (ref)
            return string.format("[[%s %d]]", u56, u42[u56][p58]);
        end or function(p59) -- Line: 265
            -- upvalues: u56 (copy)
            return "[[" .. u56 .. "]]";
        end;
    end;

    local function string_formatter(p60, p61) -- Line: 271
        -- upvalues: u4 (ref), u44 (copy), u37 (ref), u40 (ref), u43 (ref)
        local v62 = p60:gsub("([%c\\])", u4);
        local v63 = v62:find("\"");
        local v64 = v62:find("\'");
        local v65;

        if v63 and v64 then
            v62 = v62:gsub("\"", "\\\"");
            v65 = "\"";
        elseif v64 then
            v65 = "\"";
        else
            v65 = "\'";
        end;

        local v66 = p61 and 4 or 2;

        if v66 + #v62 + u44.len > u37.level_width then
            u40(u43);
            u43 = "\n";
            local indent = u44.indent;
            u40(u43);
            u43 = indent;
            u44.len = 0;

            if u37.wrap_string and #v62 + v66 > u37.level_width then
                u44.len = u44.len + 2;

                if u44.len > u37.level_width then
                    u40(u43);
                    u43 = "\n";
                    local indent2 = u44.indent;
                    u40(u43);
                    u43 = indent2;
                    u44.len = 0;
                    u40(u43);
                    u43 = "[[";
                    u44.len = 2;
                else
                    u40(u43);
                    u43 = "[[";
                end;

                while #v62 + u44.len >= u37.level_width do
                    local v67 = u37.level_width - u44.len;
                    local string_sub_ret = string.sub(v62, 1, v67);
                    u44.len = u44.len + #string_sub_ret;
                    u40(u43);
                    u43 = string_sub_ret;
                    u40(u43);
                    u43 = "\n";
                    local indent2 = u44.indent;
                    u40(u43);
                    u43 = indent2;
                    u44.len = 0;
                    v62 = string.sub(v62, v67 + 1);
                end;

                u44.len = u44.len + #v62;

                if u44.len > u37.level_width then
                    u40(u43);
                    u43 = "\n";
                    local indent2 = u44.indent;
                    u40(u43);
                    u43 = indent2;
                    u44.len = 0;
                    u40(u43);
                    u43 = v62;
                    u44.len = #v62;
                else
                    u40(u43);
                    u43 = v62;
                end;

                return "]]";
            end;
        end;

        return p61 and "[[" .. v62 .. "]]" or v65 .. v62 .. v65;
    end;

    local function table_formatter(p68) -- Line: 294
        -- upvalues: u37 (ref), string_formatter (copy), u42 (ref), u2 (ref), u44 (copy), u40 (ref), u43 (ref), u50 (copy), nop_formatter (copy), cmp (ref)
        if u37.use_tostring then
            local v69 = getmetatable(p68);

            if v69 and v69.__tostring then
                return string_formatter(tostring(p68), true);
            end;
        end;

        local v70 = nil;
        local v71 = type(p68);
        local v72;

        if u37.object_cache then
            local v73 = u42.visited_tables[p68];
            v72 = u42[v71][p68];

            if v73 == false then
                return string_formatter(string.format("%s %d", v71, v72), true);
            end;

            if v73 > 1 then
                u42.visited_tables[p68] = false;
            else
                v72 = v70;
            end;
        else
            v72 = v70;
        end;

        local v74 = tonumber(u37.depth_limit);

        if v74 and v74 < u2 then
            if v72 then
                return string.format("[[%s %d]]...", v71, v72);
            end;

            return string_formatter(tostring(p68), true);
        end;

        local u75 = #p68;
        local u76 = false;
        u44.len = u44.len + 1;

        if u44.len > u37.level_width then
            u40(u43);
            u43 = "\n";
            local indent = u44.indent;
            u40(u43);
            u43 = indent;
            u44.len = 0;
            u40(u43);
            u43 = "{";
            u44.len = 1;
        else
            u40(u43);
            u43 = "{";
        end;

        u44.indent = string.rep(" ", u37.indent_size + #u44.indent);
        local string_rep_ret, v77 = string.rep(" ", u37.indent_size - 1);
        u44.len = u44.len + #string_rep_ret;

        if v77 or u44.len <= u37.level_width then
            u40(u43);
            u43 = string_rep_ret;
        else
            u40(u43);
            u43 = "\n";
            local indent = u44.indent;
            u40(u43);
            u43 = indent;
            u44.len = 0;
            u40(u43);
            u43 = string_rep_ret;
            u44.len = #string_rep_ret;
        end;

        if v72 then
            local string_format_ret, v78 = string.format("--[[%s %d]] ", v71, v72);
            u44.len = u44.len + #string_format_ret;

            if v78 or u44.len <= u37.level_width then
                u40(u43);
                u43 = string_format_ret;
            else
                u40(u43);
                u43 = "\n";
                local indent = u44.indent;
                u40(u43);
                u43 = indent;
                u44.len = 0;
                u40(u43);
                u43 = string_format_ret;
                u44.len = #string_format_ret;
            end;
        end;

        for i = 1, u75 do
            local v79 = p68[i];
            local v80;

            if u50[type(v79)] == nop_formatter then
                v80 = i;
            elseif u37.filter_function and u37.filter_function(v79, i, p68) then
                v80 = i;
            else
                if u37.wrap_array then
                    u40(u43);
                    u43 = "\n";
                    local indent = u44.indent;
                    u40(u43);
                    u43 = indent;
                    u44.len = 0;
                    u76 = true;
                end;

                u2 = u2 + 1;
                local v81 = u50[type(v79)] or u50.table;
                local v82 = (u37.filter_function and u37.filter_function(v79, nil, nil) and "" or v81(v79)) .. ", ";
                u44.len = u44.len + #v82;

                if u44.len > u37.level_width then
                    u40(u43);
                    u43 = "\n";
                    local indent = u44.indent;
                    u40(u43);
                    u43 = indent;
                    u44.len = 0;
                    u40(u43);
                    u43 = v82;
                    u44.len = #v82;
                else
                    u40(u43);
                    u43 = v82;
                end;

                u2 = u2 - 1;
                v80 = i;
            end;
        end;

        local function is_hash_key(p83) -- Line: 353
            -- upvalues: u75 (copy)
            local v84 = tonumber(p83);

            if v84 ~= p83 or u75 < v84 then
                return true;
            end;
        end;

        local function print_kv(p85, p86, p87) -- Line: 360
            -- upvalues: u50 (ref), nop_formatter (ref), u37 (ref), u76 (ref), u40 (ref), u43 (ref), u44 (ref), u2 (ref)
            if u50[type(p86)] == nop_formatter or (u50[type(p85)] == nop_formatter or u37.filter_function and u37.filter_function(p86, p85, p87)) then
                return;
            end;

            u40(u43);
            u43 = "\n";
            local indent = u44.indent;
            u40(u43);
            u43 = indent;
            u44.len = 0;
            u76 = true;
            local v88;

            if type(p85) == "string" then
                v88 = p85:match("^[%a_][%a%d_]*$");
            else
                v88 = false;
            end;

            if v88 then
                u44.len = u44.len + #p85;
                u40(u43);
                u43 = p85;
            else
                u44.len = u44.len + 1;

                if u44.len > u37.level_width then
                    u40(u43);
                    u43 = "\n";
                    local indent2 = u44.indent;
                    u40(u43);
                    u43 = indent2;
                    u44.len = 0;
                    u40(u43);
                    u43 = "[";
                    u44.len = 1;
                else
                    u40(u43);
                    u43 = "[";
                end;

                local v89 = u50[type(p85)] or u50.table;
                local v90 = u37.filter_function and u37.filter_function(p85, nil, nil) and "" or v89(p85);

                if string.match(v90, "%[%[") then
                    local v91 = " " .. v90 .. " ";
                    u44.len = u44.len + #v91;
                    u40(u43);
                    u43 = v91;
                else
                    u44.len = u44.len + #v90;
                    u40(u43);
                    u43 = v90;
                end;

                u44.len = u44.len + 1;

                if u44.len > u37.level_width then
                    u40(u43);
                    u43 = "\n";
                    local indent2 = u44.indent;
                    u40(u43);
                    u43 = indent2;
                    u44.len = 0;
                    u40(u43);
                    u43 = "]";
                    u44.len = 1;
                else
                    u40(u43);
                    u43 = "]";
                end;
            end;

            u44.len = u44.len + 3;
            u40(u43);
            u43 = " = ";
            u2 = u2 + 1;
            local v92 = u50[type(p86)] or u50.table;
            local v93 = u37.filter_function and u37.filter_function(p86, nil, nil) and "" or v92(p86);
            u44.len = u44.len + #v93;
            u40(u43);
            u43 = v93;
            u2 = u2 - 1;
            u44.len = u44.len + 1;
            u40(u43);
            u43 = ",";
        end;

        if u37.sort_keys then
            local v94 = {};

            for i, _ in pairs(p68) do
                local v95 = tonumber(i);

                if (v95 ~= i or u75 < v95) and true or nil then
                    table.insert(v94, i);
                end;
            end;

            table.sort(v94, cmp);

            for _, v in ipairs(v94) do
                print_kv(v, p68[v], p68);
            end;
        else
            for i, v in pairs(p68) do
                local v96 = tonumber(i);

                if (v96 ~= i or u75 < v96) and true or nil then
                    print_kv(i, v, p68);
                end;
            end;
        end;

        local v97 = u37.show_metatable and getmetatable(p68);

        if v97 then
            print_kv("__metatable", v97, p68);
        end;

        u44.indent = string.rep(" ", -u37.indent_size + #u44.indent);
        u43 = string.gsub(u43, "^ +$", "");
        u43 = string.gsub(u43, ",%s*$", " ");

        if u76 then
            u40(u43);
            u43 = "\n";
            local indent = u44.indent;
            u40(u43);
            u43 = indent;
            u44.len = 0;
        end;

        u44.len = u44.len + 1;

        if u44.len > u37.level_width then
            u40(u43);
            u43 = "\n";
            local indent = u44.indent;
            u40(u43);
            u43 = indent;
            u44.len = 0;
            u40(u43);
            u43 = "}";
            u44.len = 1;
        else
            u40(u43);
            u43 = "}";
        end;

        return "";
    end;

    u50["nil"] = u37.show_nil and tostring_formatter and tostring_formatter or nop_formatter;
    local v98;

    if u37.show_boolean then
        v98 = tostring_formatter or nop_formatter;
    else
        v98 = nop_formatter;
    end;

    u50.boolean = v98;
    local v99;

    if u37.show_number then
        v99 = number_formatter or nop_formatter;
    else
        v99 = nop_formatter;
    end;

    u50.number = v99;
    local v100;

    if u37.show_function then
        local v101;

        if u37.object_cache then
            local u102 = "function";

            v101 = function(p103) -- Line: 261
                -- upvalues: u102 (copy), u42 (ref)
                return string.format("[[%s %d]]", u102, u42[u102][p103]);
            end;
        else
            local u104 = "function";

            v101 = function(p105) -- Line: 265
                -- upvalues: u104 (copy)
                return "[[" .. u104 .. "]]";
            end;
        end;

        v100 = v101 or nop_formatter;
    else
        v100 = nop_formatter;
    end;

    u50["function"] = v100;
    local v106;

    if u37.show_thread then
        local v107;

        if u37.object_cache then
            local u108 = "thread";

            v107 = function(p109) -- Line: 261
                -- upvalues: u108 (copy), u42 (ref)
                return string.format("[[%s %d]]", u108, u42[u108][p109]);
            end;
        else
            local u110 = "thread";

            v107 = function(p111) -- Line: 265
                -- upvalues: u110 (copy)
                return "[[" .. u110 .. "]]";
            end;
        end;

        v106 = v107 or nop_formatter;
    else
        v106 = nop_formatter;
    end;

    u50.thread = v106;
    local v112;

    if u37.show_userdata then
        local v113;

        if u37.object_cache then
            local u114 = "userdata";

            v113 = function(p115) -- Line: 261
                -- upvalues: u114 (copy), u42 (ref)
                return string.format("[[%s %d]]", u114, u42[u114][p115]);
            end;
        else
            local u116 = "userdata";

            v113 = function(p117) -- Line: 265
                -- upvalues: u116 (copy)
                return "[[" .. u116 .. "]]";
            end;
        end;

        v112 = v113 or nop_formatter;
    else
        v112 = nop_formatter;
    end;

    u50.userdata = v112;
    local v118;

    if u37.show_string then
        v118 = string_formatter or nop_formatter;
    else
        v118 = nop_formatter;
    end;

    u50.string = v118;

    if u37.show_table then
        nop_formatter = table_formatter or nop_formatter;
    end;

    u50.table = nop_formatter;

    if u37.object_cache then
        cache_apperance(p34, u42, u37);
    end;

    local v119 = u50[type(p34)] or u50.table;
    local v120, v121;

    if u37.filter_function and u37.filter_function(p34, nil, nil) then
        v120 = "";
        v121 = nil;
    else
        v120, v121 = v119(p34);
    end;

    u44.len = u44.len + #v120;

    if v121 or u44.len <= u37.level_width then
        u40(u43);
        u43 = v120;
    else
        u40(u43);
        u43 = "\n";
        local indent = u44.indent;
        u40(u43);
        u43 = indent;
        u44.len = 0;
        u40(u43);
        u43 = v120;
        u44.len = #v120;
    end;

    u40(u43);

    if u37.object_cache == "global" then
        u1._cache = u42;
    end;

    return table.concat(u38);
end;

function u1.pprint(...) -- Line: 454
    -- upvalues: u1 (copy)
    local v122 = { ... };

    for i = 1, select("#", ...) do
        u1.pformat(v122[i], nil, print);
        local _ = i;
    end;
end;

setmetatable(u1, {
    __call = function(p123, ...) -- Line: 466, Name: __call
        -- upvalues: u1 (copy)
        u1.pprint(...);
    end
});

return u1;