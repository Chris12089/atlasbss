-- Decompiled with Potassium's decompiler.

local function formatNumber(p1) -- Line: 3
    return tostring(p1):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
end;

return {
    Validate = function(p2) -- Line: 14, Name: Validate
        return true;
    end,

    UnitName = function(p3) -- Line: 21, Name: UnitName
        return p3.UnitName;
    end,

    Description = function(p4, p5) -- Line: 25, Name: Description
        local Description = p4.Description;

        if p4.OverrideDesc then
            local v6 = p4.OverrideDesc .. "";
            local Amount = p4.Amount;

            if v6 and typeof(v6) == "string" then
                if type(Amount) == "function" then
                    Amount = Amount(p5);
                end;

                local v7 = tostring(Amount):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");

                return string.gsub(v6, "%%amount", v7);
            end;
        end;

        return Description or "error";
    end,

    GetStat = function(p8, p9, p10) -- Line: 84, Name: GetStat
        if not p8.Temporary and p10 then
            return 0;
        end;

        local StatTools = require(game.ReplicatedStorage.StatTools);
        local Total = StatTools.GetTotal(p9, p8.Tag);

        if p8.SubtractTag then
            Total = Total - StatTools.GetTotal(p9, p8.SubtractTag);
        end;

        return Total;
    end,

    Fulfill = function(p11, p12) -- Line: 104, Name: Fulfill
        require(game.ServerStorage.PlayerTools).IncrementTotal(p12, p11.Tag, p11.Amount, true);
    end
};