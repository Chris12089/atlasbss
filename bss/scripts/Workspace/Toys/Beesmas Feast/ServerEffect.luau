-- Decompiled with Potassium's decompiler.

local u1 = require(game.ReplicatedStorage.NumberCommas:Clone());

local function test(p2, p3) -- Line: 6
    -- upvalues: u1 (copy)
    local v4 = math.pow(p2, 1.5) / 10;
    local v5 = 100 + math.floor(v4) * 10;
    print("polar power " .. p2 .. "| bees " .. p3 .. " | bpb " .. u1(v5) .. "| value " .. u1(v5 * p3 / 10 * 10000));
end;

local function testTreats(p6) -- Line: 33
    local v7 = math.pow(p6, 1.5) + 0.5;
    local v8 = math.floor(v7) + 25;
    local v9 = math.pow(p6, 0.4) + 0.5;
    local v10 = math.floor(v9) + 10;
    local v11 = math.pow(p6, 0.6) + 0.5;
    local v12 = math.floor(v11) + 15;
    print("polar " .. p6 .. "| treats " .. v8 .. "| bberries " .. v10 .. "| fruits " .. v12);
end;

local RandomPools = require(game.ReplicatedStorage.RandomPools);

return function(u13) -- Line: 61
    -- upvalues: RandomPools (copy), u1 (copy)
    task.spawn(function() -- Line: 63
        -- upvalues: u13 (copy), RandomPools (ref), u1 (ref)
        task.wait(0.9);
        local PlayerTools = require(game.ServerStorage.PlayerTools);

        if not PlayerTools.GetStats(u13) then
            return;
        end;

        local v14 = PlayerTools.CountBuffStacks(u13, "Polar Power") or 1;
        local math_pow_ret = math.pow(v14, 1.5);
        PlayerTools.Alert(u13, "🍴 Serving up some Beesmas Dinner 🍴");
        PlayerTools.Alert(u13, "🍴 More Polar Power = Larger Servings! 🍴");
        local v15 = (math.floor(math_pow_ret + 0.5) + 25) / 2 + 0.5;
        local math_floor_ret = math.floor(v15);
        local v16 = {};

        for i = 1, 2 do
            table.insert(v16, {
                Category = "Eggs",
                Type = "Treat",
                VisibleSource = "Beesmas Dinner",
                BufferMsg = true,
                Amount = math_floor_ret
            });
            local _ = i;
        end;

        local v17 = math.pow(v14, 0.4) + 0.5;
        local v18 = (math.floor(v17) + 10) / 2 + 0.5;
        local math_floor_ret2 = math.floor(v18);

        for i = 1, 2 do
            table.insert(v16, {
                Category = "Eggs",
                Type = "Bitterberry",
                VisibleSource = "Beesmas Dinner",
                BufferMsg = true,
                Amount = math_floor_ret2
            });
            local _ = i;
        end;

        local v19 = math.pow(v14, 0.6) + 0.5;
        local v20 = math.floor(v19) + 15;
        local v21 = {
            Blueberry = 1,
            Strawberry = 1,
            Pineapple = 1,
            SunflowerSeed = 1
        };

        for i = 1, 1 do
            local v22 = RandomPools.SelectFromMap(v21);
            v21[v22] = nil;
            local math_floor_ret3 = math.floor(v20 / 2 + 0.5);
            local _ = i;

            for i2 = 1, 2 do
                table.insert(v16, {
                    Category = "Eggs",
                    BufferMsg = true,
                    VisibleSource = "Beesmas Dinner",
                    Type = v22,
                    Amount = math_floor_ret3
                });
                local _ = i2;
            end;
        end;

        require(game.ServerStorage.LootRing).SpawnSemiCircle(v16, script.Parent.Platform.LootPosCenter.WorldPosition, script.Parent.Platform.LootPosStart.WorldPosition, 10, { u13 }, false, 30, nil, nil, 0.05);
        local v23 = 100 + math.floor(math_pow_ret / 10) * 10;
        local v24 = "+" .. u1(PlayerTools.CountBees(u13) * v23) .. " Bond (from Beesmas Dinner)";
        PlayerTools.Alert(u13, v24);
        PlayerTools.GiveBondToAllBees(u13, v23);
        PlayerTools.GiveMoodToAllBees(u13, 0.5, true);
    end);
end;