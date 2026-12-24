-- Decompiled with Potassium's decompiler.

local u1 = nil;
u1 = {
    Validate = function(p2) -- Line: 97, Name: Validate
        if p2.Amount then
            return true;
        end;

        return false, "No amount";
    end,

    UnitName = function(p3) -- Line: 103, Name: UnitName
        if p3.Zone == nil then
            return p3.Color == nil and "Pollen" or p3.Color .. " Pollen";
        end;

        return p3.Zone .. " Pollen";
    end,

    Description = function(p4, p5) -- Line: 4, Name: paramsToDescription
        local v6 = p4.Desc or p4.Description;

        if type(v6) == "string" then
            return v6;
        end;

        local Amount = p4.Amount;
        local v7;

        if type(Amount) == "number" then
            v7 = "" .. Amount;
        else
            v7 = "" .. Amount(p5);
        end;

        local v8 = require(game.ReplicatedStorage.NumberCommas)(v7);

        if p4.Zone == nil then
            if p4.Color ~= nil then
                return "Collect " .. v8 .. " " .. p4.Color .. " Pollen.";
            end;

            if p4.Tag then
                return "Collect " .. v8 .. " Pollen with " .. (p4.Tag == "Sticker-Seeker" and "the Sticker-Seeker" or p4.Tag) .. ".";
            end;

            return p4.Tags and (p4.Description or p4.Desc or "error") or "Collect " .. v8 .. " Pollen.";
        end;

        local v9 = "Collect " .. v8;

        if p4.Color ~= nil then
            v9 = v9 .. " " .. p4.Color;
        end;

        return v9 .. " Pollen from the " .. p4.Zone .. ".";
    end,

    GetStat = function(p10, p11) -- Line: 119, Name: GetStat
        local StatTools = require(game.ReplicatedStorage.StatTools);
        local RawPollenTotal = StatTools.GetRawPollenTotal(p11, p10);

        if not p10.Challenge then
            RawPollenTotal = RawPollenTotal - StatTools.GetPollenTotal(p11, p10, true);
        end;

        return RawPollenTotal;
    end,

    GetServerStat = function(p12) -- Line: 167, Name: GetServerStat
        local PollenTools = require(game.ServerStorage.PollenTools);

        if p12.Zone ~= nil then
            return PollenTools.GetServerPollenTotalByZone(p12.Zone);
        end;

        if p12.Color then
            return PollenTools.GetServerPollenTotalByColor(p12.Color);
        end;

        return PollenTools.GetServerPollenTotal();
    end,

    GetGroupStat = function(p13, p14) -- Line: 186, Name: GetGroupStat
        -- upvalues: u1 (ref)
        local PlayerTools = require(game.ServerStorage.PlayerTools);
        local v15 = 0;

        for _, v in ipairs(p14) do
            local Stats = PlayerTools.GetStats(v);

            if Stats then
                v15 = v15 + u1.GetStat(p13, Stats);
            end;
        end;

        return v15;
    end,

    Fulfill = function(p16, p17) -- Line: 202, Name: Fulfill
        local Amount = p16.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(require(game.ServerStorage.PlayerTools).GetStats(p17));
        end;

        local v18 = {
            Category = "Pollen",
            Amount = Amount
        };

        if p16.Zone then
            v18.Zone = p16.Zone;
        end;

        if p16.Color then
            v18.Color = p16.Color;
        end;

        if p16.Tag then
            v18.Tag = p16.Tag;
        end;

        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p17);
        require(game.ReplicatedStorage.ItemPackages).Give(v18, Stats, p17);
    end
};

return u1;