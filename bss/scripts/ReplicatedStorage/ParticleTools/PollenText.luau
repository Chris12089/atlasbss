-- Decompiled with Potassium's decompiler.

local v1 = {};
local _ = 1 / math.sqrt(199, 0.25);
require(game.ReplicatedStorage.NumberCommas);
local MoneyLib = require(game.ReplicatedStorage.Utils.MoneyLib);
local Color3_fromRGB_ret = Color3.fromRGB(253, 95, 52);
local Color3_fromRGB_ret2 = Color3.fromRGB(77, 156, 255);
local SteppedScaler = require(game.ReplicatedStorage.Utils.SteppedScaler);
local u2 = SteppedScaler.new({ { 1000, 2, 1 }, { 25000, 2, 1 }, { 100000, 2, 1 }, { 1000000, 2, 1 }, { 10000000, 3, 1 }, { 100000000, 4, 1 }, { 1000000000, 5, 1 }, { 10000000000, 5, 1 }, { 1000000000000, 5, 1 }, { 10000000000000, 5, 1 } });
local u3 = SteppedScaler.new({ { 100, 0.3, 1 }, { 1000, 0.3, 3 }, { 10000, 0.3, 1 }, { 100000, 0.3, 1 }, { 1000000, 0.3, 1 }, { 10000000, 0.3, 1 }, { 100000000, 0.5, 1 }, { 1000000000, 0.6, 1 } });

function v1.MakeAbbreviatedText(p4) -- Line: 89
    -- upvalues: u2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u3 (copy), MoneyLib (copy)
    local Pos = p4.Pos;

    if Pos then
        local v5;

        if p4.RawAmount then
            v5 = p4.RawAmount;
        else
            v5 = p4.Amount;
        end;

        local v6 = u2:Transform(v5);
        local Vector3_new_ret = Vector3.new(Pos.X, Pos.Y + 2 + v6, Pos.Z);
        local v7 = nil;

        if p4.Color ~= nil then
            if p4.Color == "Red" then
                v7 = Color3_fromRGB_ret;
            elseif p4.Color == "Blue" then
                v7 = Color3_fromRGB_ret2;
            end;
        end;

        local v8 = 0.5 + u3:Transform(v5 < 1 and 1 or v5);
        local math_log10_ret = math.log10(v5);
        local v9 = 0.4 + (v8 + math.floor(math_log10_ret) * 0.25);
        local v10 = "+" .. MoneyLib.NumToString(v5);
        local v11, v12;

        if p4.Crit then
            if p4.SuperCrit then
                v11 = 1.5;
                v12 = { "SuperCrit" };
            else
                v11 = 1.25;
                v12 = { "Crit" };
            end;
        else
            v11 = 1;
            v12 = nil;
        end;

        local v13 = require(script.Parent):MakeText(Vector3_new_ret, v10, v7, v9, v11, v12);

        if p4.Crit or p4.SuperCrit then
            v13.TextLabel.Font = "SourceSansBold";
        end;

        return v13;
    end;
end;

return v1;