-- Decompiled with Potassium's decompiler.

local EggTypes = require(game.ReplicatedStorage.EggTypes);
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
local u1 = nil;

local function getTreatNames() -- Line: 22
    -- upvalues: u1 (ref), EggTypes (copy)
    if not u1 then
        u1 = {};

        for i, v in pairs(EggTypes.GetTypes()) do
            if type(v) == "table" and v.TreatValue then
                table.insert(u1, i);
            end;
        end;
    end;

    return u1;
end;

return {
    Validate = function(p2) -- Line: 42, Name: Validate
        if p2.Amount then
            return true;
        end;

        return false, "no amount specified for feed treats task";
    end,

    UnitName = function(p3) -- Line: 51, Name: UnitName
        return "Treats Fed";
    end,

    Description = function(p4, p5) -- Line: 57, Name: Description
        -- upvalues: NumberCommas (copy)
        if p4.Description and type(p4.Description) == "string" then
            return p4.Description;
        end;

        local Amount = p4.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(p5);
        end;

        return Amount == 1 and "Feed any Treat to a Bee." or "Feed " .. NumberCommas("" .. Amount) .. " Treats of any kind to your Bees.";
    end,

    GetStat = function(p6, p7) -- Line: 77, Name: GetStat
        -- upvalues: getTreatNames (copy)
        local EggUses = p7.Totals.EggUses;

        if not EggUses then
            return 0;
        end;

        local v8 = 0;

        for _, v in ipairs((getTreatNames())) do
            v8 = v8 + (EggUses[v] or 0);
        end;

        return v8;
    end,

    Fulfill = function(p9, p10) -- Line: 92, Name: Fulfill
        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p10);

        if not Stats then
            return;
        end;

        local EggUses = Stats.Totals.EggUses;
        local Amount = p9.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(require(game.ServerStorage.PlayerTools).GetStats(p10));
        end;

        EggUses.Treat = (EggUses.Treat or 0) + Amount;
    end
};