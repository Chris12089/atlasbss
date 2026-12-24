-- Decompiled with Potassium's decompiler.

local EggTypes = require(game.ReplicatedStorage.EggTypes);
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

return {
    Validate = function(p1) -- Line: 10, Name: Validate
        -- upvalues: EggTypes (copy)
        if not p1.Item then
            return false, "no items specified for donate to wind shrine task";
        end;

        if EggTypes.Exists(p1.Item) then
            return true;
        end;

        return false, "invalid item " .. p1.Item .. " specified for donate to wind shrine task";
    end,

    UnitName = function(p2) -- Line: 21, Name: UnitName
        -- upvalues: EggTypes (copy)
        return EggTypes.Get(p2.Item).PluralDisplayName;
    end,

    Description = function(p3, p4) -- Line: 29, Name: Description
        -- upvalues: EggTypes (copy), NumberCommas (copy)
        EggTypes.Get(p3.Item);
        local v5 = p3.Amount or 0;

        if type(v5) == "function" then
            v5 = v5(p4);
        end;

        local v6 = EggTypes.Get(p3.Item);
        local v7;

        if v5 == 1 then
            v7 = "Donate 1 " .. v6.DisplayName;
        else
            v7 = "Donate " .. NumberCommas("" .. v5) .. " " .. v6.PluralDisplayName;
        end;

        return v7 .. " to the Wind Shrine";
    end,

    GetStat = function(p8, p9, p10) -- Line: 57, Name: GetStat
        return p9.WindShrine and (p9.WindShrine.Donations[p8.Item] or 0) or 0;
    end,

    Fulfill = function(p11, p12) -- Line: 73, Name: Fulfill
        local v13 = p11.Amount or 0;

        if type(v13) == "function" then
            v13 = v13(require(game.ServerStorage.PlayerTools).GetStats(p12));
        end;

        local v14 = require(game.ServerStorage.WindShrine).MakePlayerInfoReader(p12);
        v14:SetDonationCount(p11.Item, v14:GetDonationCount(p11.Item) + v13);
    end
};