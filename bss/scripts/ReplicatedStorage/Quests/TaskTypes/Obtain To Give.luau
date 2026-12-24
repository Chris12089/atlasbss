-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.EggTypes);
require(game.ReplicatedStorage.NumberCommas);

local function _resolvePack(p1, p2) -- Line: 6
    local v3 = p1.Pack or p1.Item;
    local v4 = {
        Category = v3.Category or "Eggs"
    };
    local v5 = 1;

    if v3.Type then
        if type(v3.Type) == "table" then
            if not p2 then
                warn("error params", p1, "stats", p2);
                error("trying to respolve variable sticker WITHOUT player file");
            end;

            local Type = v3.Type;
            local v6 = p2 and (p2.UserId or 0) or 0;
            local v7 = (v6 % (string.len(Type[1]) + 10000000) + math.floor(v6 / (#Type + 700000))) % #Type + 1;
            v5 = math.floor(v7);
            v4.Type = Type[v5];
        else
            v4.Type = v3.Type;
        end;
    end;

    local v8 = v3.Amount or 1;

    if type(v8) == "function" then
        v8 = v8(p2, p1);
    elseif type(v8) == "table" then
        if v5 then
            v8 = v8[v5];
        else
            v8 = v8[1];
        end;
    end;

    v4.Amount = v8;

    return v4;
end;

return {
    Validate = function(p9) -- Line: 70, Name: Validate
        return (p9.Pack or p9.Item) and true or false;
    end,

    UnitName = function(p10, p11) -- Line: 81, Name: UnitName
        -- upvalues: _resolvePack (copy)
        local v12 = _resolvePack(p10, p11);

        return require(game.ReplicatedStorage.ItemPackages).Title(v12, true);
    end,

    Description = function(p13, p14) -- Line: 87, Name: Description
        -- upvalues: _resolvePack (copy)
        if p13.DescriptionOverride then
            return p13.DescriptionOverride;
        end;

        local v15 = _resolvePack(p13, p14);
        local v16 = "Obtain " .. require(game.ReplicatedStorage.ItemPackages).NumericDescription(v15);

        if p13.NPC then
            return v16 .. " to give to " .. p13.NPC .. ".";
        end;

        return v16 .. " to turn in.";
    end,

    GetGoal = function(p17, p18) -- Line: 119, Name: GetGoal
        -- upvalues: _resolvePack (copy)
        return _resolvePack(p17, p18).Amount;
    end,

    GetStat = function(p19, p20, p21) -- Line: 125, Name: GetStat
        -- upvalues: _resolvePack (copy)
        if p21 then
            return 0;
        end;

        local v22 = _resolvePack(p19, p20);

        if v22.Category == "Eggs" then
            return p20.Eggs[v22.Type] or 0;
        end;

        if v22.Category ~= "Sticker" then
            return 0;
        end;

        local TakablesOfType = require(game.ReplicatedStorage.Stickers).GetTakablesOfType(p20, v22.Type, v22.Amount);

        return TakablesOfType and #TakablesOfType or 0;
    end,

    OnComplete = function(p23, p24) -- Line: 172, Name: OnComplete
        -- upvalues: _resolvePack (copy)
        local PlayerTools = require(game.ServerStorage.PlayerTools);
        local Stats = PlayerTools.GetStats(p24);

        if not Stats then
            return false;
        end;

        local v25 = _resolvePack(p23, Stats);
        v25.Alert = true;
        v25.Logged = true;

        return PlayerTools.TakeItem(p24, v25);
    end,

    Fulfill = function(p26, p27) -- Line: 194, Name: Fulfill
        -- upvalues: _resolvePack (copy)
        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p27);

        if not Stats then
            return;
        end;

        local v28 = _resolvePack(p26, Stats);
        require(game.ServerStorage.PlayerTools).GiveItem(p27, v28);
    end
};