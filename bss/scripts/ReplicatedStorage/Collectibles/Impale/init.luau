-- Decompiled with Potassium's decompiler.

local v3 = {
    Validate = function(p1) -- Line: 5, Name: Validate
        return p1.Type == "Impale";
    end,

    Sound = function(p2) -- Line: 11, Name: Sound
        return nil;
    end
};
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 111);

local function privateEffect(p4, p5) -- Line: 30
    -- upvalues: Color3_fromRGB_ret (copy)
    if not (p4.Bee and p4.Bee.File) then
        return;
    end;

    local Bee = p4.Bee;
    local Player = p5.Player;
    local Lvl = Bee.File.Lvl;
    local u6 = require(game.ReplicatedStorage.BeeStats).HasTrait(Bee.File, "Gifted");
    local PlayerSnapshots = require(game.ServerStorage.PlayerSnapshots);
    local MonsterManager = require(game.ServerStorage.MonsterManager);
    local BeeTools = require(game.ServerStorage.BeeTools);
    local u7 = require(game.ServerStorage.PlayerTools).GetStatMod(p5, "ImpaleDamageMultiplier") or 1;
    local Attack = BeeTools.GetAttack(Bee);
    local u8 = Attack * 2;
    local u9 = {};
    local u10 = 0;
    local u11;

    if u6 then
        u11 = Lvl + 1;
    else
        u11 = Lvl;
    end;

    local u12 = 50 + 50 * Lvl;
    local Collectibles = require(game.ReplicatedStorage.Collectibles);
    require(game.ServerStorage.SoundTools).Play(script.Sound:Clone(), p4.Pos, 8);

    local function impaleEnemy(p13, p14) -- Line: 78
        -- upvalues: u6 (copy), Color3_fromRGB_ret (ref), u11 (copy), MonsterManager (copy), Player (copy), u8 (copy), u9 (copy), u10 (ref), u12 (copy), Collectibles (copy), Attack (copy), u7 (copy), BeeTools (copy), Bee (copy)
        if not (p13 and (p13.Parent and p13.PrimaryPart)) then
            return;
        end;

        local v15 = script.Thorn:Clone();

        if u6 then
            v15.Color = Color3_fromRGB_ret;
        end;

        local Position = p13:GetPrimaryPartCFrame().Position;
        v15.Position = Position - Vector3.new(0, v15.Size.Y, 0);
        v15.Parent = game.Workspace.Particles;
        local Level = p13:FindFirstChild("Level");
        local v16 = not Level and 1 or Level.Value;

        if u11 < v16 and 1 / (1 + (v16 - u11)) < math.random() then
            MonsterManager:RegisterMiss(p13, Player);

            return;
        end;

        local v17 = u8;
        local v18 = u9[p13];
        local v19;

        if v18 then
            v19 = v18 + 1;
        else
            v19 = 1;
            u10 = u10 + 1;
            Collectibles.Make({
                Dur = 8,
                Pos = Position,
                Item = {
                    Category = "Honey",
                    Alert = true,
                    Source = "Impale",
                    BufferMsg = true,
                    Amount = u12
                },
                Tags = { "Honey" },
                Targets = { Player }
            });
        end;

        u9[p13] = v19;
        local v20 = p13:FindFirstChildOfClass("Humanoid");

        if v20 then
            v17 = v17 + v20.Health * 0.05;
        end;

        if v17 > 1000 then
            v17 = math.pow(v17 - 1000, 0.5) + 1000;
        end;

        local v21 = v17 * 0.05 + v17 / v19 * 0.95;

        if v21 < Attack then
            v21 = Attack;
        end;

        local math_floor_ret = math.floor(v21 * u7 + 0.5);
        local v22, v23, v24 = BeeTools.RollCrit(Bee, math_floor_ret, true);

        if v24 then
            v22 = math.floor(v22 * 0.75 + 0.5);
        end;

        MonsterManager:Damage(p13, Player, v22, v23, nil, nil, v24);
    end;

    if type(p4.ImpaleTargets) == "table" then
        local v25 = #p4.ImpaleTargets;
        local v26 = p4.ImpaleStagger or 0;

        for i, v in ipairs(p4.ImpaleTargets) do
            task.delay(v25 <= 1 and 0 or v26 * ((i - 1) / (v25 - 1)), impaleEnemy, v);
        end;

        return;
    end;

    local v27 = 0;

    while v27 < Lvl do
        local NearbyMonsters = PlayerSnapshots:GetNearbyMonsters(Player, 75, nil, true);

        if not NearbyMonsters or #NearbyMonsters == 0 then
            break;
        end;

        for _, v in ipairs(NearbyMonsters) do
            impaleEnemy(v);
            v27 = v27 + 1;

            if Lvl <= v27 then
                break;
            end;

            task.wait(math.random() * 0.1);
        end;

        if v27 < Lvl then
            task.wait(0.2);
        end;
    end;
end;

function v3.Effect(u28, u29) -- Line: 245
    -- upvalues: privateEffect (copy)
    task.spawn(function() -- Line: 247
        -- upvalues: privateEffect (ref), u28 (copy), u29 (copy)
        task.wait();
        privateEffect(u28, u29);
    end);
end;

function v3.Description(p30) -- Line: 254
    return "";
end;

function v3.Visuals(p31) -- Line: 260
    return Color3.fromRGB(2, 2, 5), script.Icon.Texture, Color3.fromRGB(152, 211, 255);
end;

return v3;