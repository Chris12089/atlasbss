-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 3
    local PlayerTools = require(game.ServerStorage.PlayerTools);
    local v2 = PlayerTools.GetStat(u1, { "Totals", "ToyUses", "Samovar" }) or 0;
    local u3 = math.min(60 + v2 * 5, 240) * 60;
    local RandomTypeName = require(game.ReplicatedStorage.NectarTypes).GetRandomTypeName();
    local u4 = {};
    local math_min_ret = math.min(3 + v2, 30);
    local v5, v6;

    if math_min_ret >= 10 then
        v5 = math.floor(math_min_ret / 10);
        v6 = math_min_ret - v5 * 10;
        math_min_ret = 10;
    else
        v5 = 1;
        v6 = 0;
    end;

    for i = 1, math_min_ret do
        local v7;

        if i == 1 then
            v7 = v5 + v6;
        else
            v7 = v5;
        end;

        table.insert(u4, {
            Category = "Eggs",
            Type = "Honeysuckle",
            Source = "Samovar",
            BufferMsg = true,
            Amount = v7
        });
        local _ = i;
    end;

    local v8 = v2 > 25 and { { "Oil", 1 }, { "Enzymes", 1 }, { "Gumdrops", 25 }, { "Glitter", 1 }, { "TicketPlanter", 1 } } or { { "Oil", 1 }, { "Enzymes", 1 }, { "Gumdrops", 25 }, { "Glitter", 1 }, { "TicketPlanter", 1 }, { "Oil", 1 }, { "Enzymes", 1 }, { "Gumdrops", 25 }, { "Glitter", 1 }, { "TicketPlanter", 1 }, { "Oil", 1 }, { "Enzymes", 1 }, { "Gumdrops", 25 }, { "Glitter", 1 }, { "TicketPlanter", 1 }, { "Oil", 1 }, { "Enzymes", 1 }, { "Gumdrops", 25 }, { "Glitter", 1 }, { "TicketPlanter", 1 }, { "Oil", 1 }, { "Enzymes", 1 }, { "Gumdrops", 25 }, { "Glitter", 1 }, { "Turpentine", 1 } };
    local v9 = v8[v2 % #v8 + 1];
    local math_floor_ret = math.floor(#u4 * 0.75);
    table.insert(u4, math_floor_ret, {
        Category = "Eggs",
        Source = "Samovar",
        Type = v9[1],
        Amount = v9[2]
    });
    local v10 = v2 % 10;
    local v11 = v2 % 100;
    local v12 = "This is your " .. (v2 .. (v11 >= 11 and v11 <= 13 and "th" or (v10 == 1 and "st" or (v10 == 2 and "nd" or (v10 == 3 and "rd" or "th"))))) .. " time using the Samovar.";

    if v2 > 0 then
        PlayerTools.Alert(u1, v12);
    end;

    PlayerTools.Alert(u1, "Each time you use it, the brew gets stronger...");
    task.delay(1.8, function() -- Line: 126
        -- upvalues: PlayerTools (copy), u1 (copy), RandomTypeName (copy), u3 (copy), u4 (copy)
        if not PlayerTools.GetStats(u1) then
            return;
        end;

        local script_Parent = script.Parent;
        PlayerTools.GiveNectar(u1, RandomTypeName, u3, script_Parent.Platform.NectarPos.WorldPosition, nil, "Samovar");
        local Position = script_Parent.Platform.Circle.Position;
        local WorldPosition = script_Parent.Platform.TokenPos.WorldPosition;
        local Vector3_new_ret = Vector3.new(Position.X, WorldPosition.Y, Position.Z);
        local v13 = { u1 };
        require(game.ServerStorage.LootRing).SpawnSemiCircle(u4, Vector3_new_ret, WorldPosition, 6.25, v13, false, 30, nil, nil, 0.15);
    end);
end;