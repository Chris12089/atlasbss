-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.EggTypes);
require(game.ReplicatedStorage.NumberCommas);

local function _anyOfIndex(p1, p2, p3) -- Line: 40
    if not p3 then
        return 1;
    end;

    local Stickers = require(game.ReplicatedStorage.Stickers);
    local StickerFile = require(game.ReplicatedStorage.Stickers.StickerFile);
    local PlayerData = Stickers.GetPlayerData(p3);

    if PlayerData then
        PlayerData = PlayerData.Book;
    end;

    if type(PlayerData) ~= "table" then
        return 1;
    end;

    local v4 = {};

    for i, v in ipairs(p1) do
        local success, result = pcall(Stickers._ResolveTypeID, v);

        if success and (result and v4[result] == nil) then
            v4[result] = i;
        end;
    end;

    local v5 = {};

    for _, v in ipairs(PlayerData) do
        local v6 = v4[v.TypeID];

        if v6 then
            local v7 = StickerFile.FromData(v);
            local v8 = v5[v6];

            if not v8 then
                v8 = {
                    Count = 0
                };
                v5[v6] = v8;
            end;

            v8.Count = v8.Count + 1;
            local v9 = v7.BookIndex or (1 / 0);

            if v7:IsPlaced() then
                if not v8.Placed or v9 < v8.Placed then
                    v8.Placed = v9;
                end;
            elseif not v8.Loose or v9 < v8.Loose then
                v8.Loose = v9;
            end;
        end;
    end;

    local v10 = nil;
    local v11 = nil;
    local v12 = 1;

    for i = 1, #p1 do
        local v13 = v5[i];
        local v14;

        if v13 then
            local v15 = (p2 <= v13.Count and 0 or 2) + (v13.Loose and 0 or 1);
            local v16 = v13.Loose or v13.Placed;

            if v11 == nil or (v15 < v11 or v15 == v11 and v16 < v10) then
                v12 = i;
                v11 = v15;
                v10 = v16;
                v14 = v12;
                local v17 = v12;
                v12 = v14;
                v17 = v14;
            else
                v14 = i;
            end;
        else
            v14 = i;
        end;
    end;

    return v12;
end;

local function _resolvePack(p18, p19) -- Line: 103
    -- upvalues: _anyOfIndex (copy)
    local v20 = p18.Pack or p18.Item;
    local v21 = {
        Category = v20.Category or "Eggs"
    };
    local v22 = 1;

    if v20.Type then
        if type(v20.Type) == "table" then
            if not p19 then
                warn("error params", p18, "stats", p19);
                error("trying to respolve variable sticker WITHOUT player file");
            end;

            local Type = v20.Type;
            local v23 = p19 and (p19.UserId or 0) or 0;
            local v24 = v23 % (string.len(Type[1]) + 10000000) + math.floor(v23 / (#Type + 700000));

            if type(v20.TypeShift) == "number" then
                v24 = v24 + math.floor(v20.TypeShift);
            end;

            v22 = math.floor(v24 % #Type + 1);

            if v20.AnyOf then
                v22 = _anyOfIndex(Type, type(v20.Amount) ~= "number" and 1 or v20.Amount, p19);
            end;

            v21.Type = Type[v22];
        else
            v21.Type = v20.Type;
        end;
    end;

    local v25 = v20.Amount or 1;

    if type(v25) == "function" then
        v25 = v25(p19, p18);
    elseif type(v25) == "table" then
        if v22 then
            v25 = v25[v22];
        else
            v25 = v25[1];
        end;
    end;

    v21.Amount = v25;

    return v21;
end;

return {
    Validate = function(p26) -- Line: 174, Name: Validate
        return (p26.Pack or p26.Item) and true or false;
    end,

    UnitName = function(p27, p28) -- Line: 185, Name: UnitName
        -- upvalues: _resolvePack (copy)
        local v29 = _resolvePack(p27, p28);

        return require(game.ReplicatedStorage.ItemPackages).Title(v29, true);
    end,

    Description = function(p30, p31) -- Line: 191, Name: Description
        -- upvalues: _resolvePack (copy)
        if p30.DescriptionOverride then
            return p30.DescriptionOverride;
        end;

        local v32 = _resolvePack(p30, p31);
        local v33 = "Obtain " .. require(game.ReplicatedStorage.ItemPackages).NumericDescription(v32);

        if p30.NPC then
            return v33 .. " to give to " .. p30.NPC .. ".";
        end;

        return v33 .. " to turn in.";
    end,

    GetGoal = function(p34, p35) -- Line: 223, Name: GetGoal
        -- upvalues: _resolvePack (copy)
        return _resolvePack(p34, p35).Amount;
    end,

    GetGivePack = function(p36, p37) -- Line: 229, Name: GetGivePack
        -- upvalues: _resolvePack (copy)
        return _resolvePack(p36, p37);
    end,

    GetStat = function(p38, p39, p40) -- Line: 238, Name: GetStat
        -- upvalues: _resolvePack (copy)
        if p40 then
            return 0;
        end;

        local v41 = _resolvePack(p38, p39);

        if v41.Category == "Eggs" then
            return p39.Eggs[v41.Type] or 0;
        end;

        if v41.Category ~= "Sticker" then
            return 0;
        end;

        local TakablesOfType = require(game.ReplicatedStorage.Stickers).GetTakablesOfType(p39, v41.Type, v41.Amount);

        return TakablesOfType and #TakablesOfType or 0;
    end,

    OnComplete = function(p42, p43) -- Line: 285, Name: OnComplete
        -- upvalues: _resolvePack (copy)
        local PlayerTools = require(game.ServerStorage.PlayerTools);
        local Stats = PlayerTools.GetStats(p43);

        if not Stats then
            return false;
        end;

        local v44 = _resolvePack(p42, Stats);
        v44.Alert = true;
        v44.Logged = true;

        return PlayerTools.TakeItem(p43, v44);
    end,

    Fulfill = function(p45, p46) -- Line: 307, Name: Fulfill
        -- upvalues: _resolvePack (copy)
        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p46);

        if not Stats then
            return;
        end;

        local v47 = _resolvePack(p45, Stats);
        require(game.ServerStorage.PlayerTools).GiveItem(p46, v47);
    end
};