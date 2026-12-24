-- Decompiled with Potassium's decompiler.

local ReadableTimeString = require(game.ReplicatedStorage.ReadableTimeString);
local TimeString = require(game.ReplicatedStorage.TimeString);

return {
    Validate = function(p1) -- Line: 12, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "No amount";
    end,

    UnitName = function(p2) -- Line: 27, Name: UnitName
        return "Nectar";
    end,

    Description = function(p3, p4) -- Line: 32, Name: Description
        -- upvalues: ReadableTimeString (copy)
        local Amount = p3.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(p4);
        end;

        local v5 = "Collect " .. ReadableTimeString(Amount, true) .. " of ";
        local NectarType = p3.NectarType;

        if NectarType then
            v5 = v5 .. NectarType .. " ";
        end;

        return v5 .. "Nectar.";
    end,

    ProgressDescription = function(p6, p7) -- Line: 57, Name: ProgressDescription
        -- upvalues: TimeString (copy)
        local v8 = math.clamp(p6 / p7, 0, 1) * 10000 / 100;
        local math_floor_ret = math.floor(v8);

        return TimeString(p6, true) .. " (" .. math_floor_ret .. "%)";
    end,

    GetStat = function(p9, p10) -- Line: 73, Name: GetStat
        local Nectar = p10.Totals.Nectar;

        return not Nectar and 0 or (p9.NectarType and (Nectar[p9.NectarType] or 0) or Nectar.All);
    end,

    GetServerStat = function(p11) -- Line: 89, Name: GetServerStat
    end,

    GetGroupStat = function(p12, p13) -- Line: 93, Name: GetGroupStat
    end,

    Fulfill = function(p14, p15) -- Line: 97, Name: Fulfill
        local v16 = p14.NectarType or "Satisfying";
        require(game.ServerStorage.PlayerTools).GiveNectar(p15, v16, p14.Amount, (Vector3.new()));
    end
};