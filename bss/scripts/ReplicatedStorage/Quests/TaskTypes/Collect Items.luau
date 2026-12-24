-- Decompiled with Potassium's decompiler.

local EggTypes = require(game.ReplicatedStorage.EggTypes);
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

return {
    Validate = function(p1) -- Line: 10, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "no amount specified for have item task";
    end,

    UnitName = function(p2) -- Line: 20, Name: UnitName
        -- upvalues: EggTypes (copy)
        return EggTypes.Get(p2.Item).PluralDisplayName;
    end,

    Description = function(p3, p4) -- Line: 28, Name: Description
        -- upvalues: EggTypes (copy), NumberCommas (copy)
        if p3.DescriptionOverride then
            return p3.DescriptionOverride;
        end;

        local Amount = p3.Amount;

        if type(Amount) == "function" then
            Amount = Amount(p4);
        end;

        EggTypes.Get(p3.Item);
        local v5 = Amount == 1 and "Collect 1 " or "Collect " .. NumberCommas(Amount) .. " ";
        local v6;

        if p3.Item or p3.EggType then
            local v7 = EggTypes.Get(p3.Item);

            if Amount == 1 then
                v6 = v5 .. v7.DisplayName;
            else
                v6 = v5 .. v7.PluralDisplayName;
            end;
        else
            v6 = v5 .. "Items";
        end;

        if p3.Source then
            local v8 = p3.VisibleSource or p3.Source;

            if type(v8) == "table" then
                v8 = v8[1];
            end;

            v6 = v6 .. " from " .. v8;
        end;

        return v6 .. ".";
    end,

    GetStat = function(p9, p10, p11) -- Line: 79, Name: GetStat
        local v12 = p9.Item or p9.EggType;
        local v13 = p9.Source or p9.Src;
        local Totals = p10.Totals;
        local v14 = 0;

        if v13 then
            local EggsBySource = Totals.EggsBySource;

            if not v12 then
                local v15 = type(v13) ~= "table" and { v13 } or v13;
                local v16 = 0;

                for _, v in ipairs(v15) do
                    if v ~= "Blender Refund" then
                        local v17 = v;

                        for _, v2 in pairs(EggsBySource) do
                            if v2[v17] then
                                v16 = v16 + v2[v17];
                            end;
                        end;
                    end;
                end;

                return v16;
            end;

            local v18 = EggsBySource[v12];

            if v18 then
                local v19 = type(v13) ~= "table" and { v13 } or v13;
                local v20 = 0;

                for _, v in ipairs(v19) do
                    v20 = v20 + (v18[v] or 0);
                end;

                return v20;
            end;
        else
            v14 = Totals.EggsReceived[v12] or 0;

            if p10.Totals.EggsBySource then
                local v21 = p10.Totals.EggsBySource[v12];

                if v21 and v21["Blender Refund"] then
                    v14 = v14 - v21["Blender Refund"];
                end;
            end;
        end;

        return v14;
    end,

    Fulfill = function(p22, p23) -- Line: 154, Name: Fulfill
        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p23);

        if not Stats then
            return;
        end;

        local v24 = p22.Item or p22.EggType;
        local v25 = p22.Source or p22.Src;
        local Totals = Stats.Totals;

        if v25 then
            local EggsBySource = Totals.EggsBySource;
            local v26 = EggsBySource[v24];

            if not v26 then
                v26 = {};
                EggsBySource[v24] = v26;
            end;

            if type(v25) == "table" then
                v25 = v25[1];
            end;

            v26[v25] = (v26[v25] or 0) + p22.Amount;
        else
            local EggsReceived = Totals.EggsReceived;
            EggsReceived[v24] = (EggsReceived[v24] or 0) + p22.Amount;
        end;

        require(game.ServerStorage.PlayerTools).CacheReset(p23);
    end
};