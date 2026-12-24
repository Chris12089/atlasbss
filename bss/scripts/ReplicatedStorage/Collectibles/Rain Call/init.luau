-- Decompiled with Potassium's decompiler.

local u1 = {
    ["Dandelion Field"] = {
        ["Sunflower Field"] = 1,
        ["Mushroom Field"] = 1,
        ["Clover Field"] = 1,
        ["Blue Flower Field"] = 0.5,
        ["Spider Field"] = 0.25
    },
    ["Sunflower Field"] = {
        ["Coconut Field"] = 2,
        ["Dandelion Field"] = 1,
        ["Rose Field"] = 1,
        ["Mushroom Field"] = 1,
        ["Clover Field"] = 0.25
    },
    ["Mushroom Field"] = {
        ["Strawberry Field"] = 1,
        ["Spider Field"] = 1,
        ["Sunflower Field"] = 0.25,
        ["Dandelion Field"] = 0.25
    },
    ["Clover Field"] = {
        ["Dandelion Field"] = 1,
        ["Blue Flower Field"] = 1,
        ["Bamboo Field"] = 1,
        ["Spider Field"] = 0.25,
        ["Pineapple Patch"] = 0.125
    },
    ["Blue Flower Field"] = {
        ["Bamboo Field"] = 2,
        ["Clover Field"] = 2,
        ["Dandelion Field"] = 1,
        ["Spider Field"] = 0.125
    },
    ["Bamboo Field"] = {
        ["Spider Field"] = 1,
        ["Pineapple Patch"] = 1,
        ["Blue Flower Field"] = 1,
        ["Strawberry Field"] = 0.25,
        ["Stump Field"] = 0.125
    },
    ["Spider Field"] = {
        ["Bamboo Field"] = 1,
        ["Strawberry Field"] = 1,
        ["Mushroom Field"] = 1,
        ["Cactus Field"] = 0.5,
        ["Dandelion Field"] = 0.5
    },
    ["Pineapple Patch"] = {
        ["Stump Field"] = 1,
        ["Bamboo Field"] = 1,
        ["Mountain Top Field"] = 1,
        ["Clover Field"] = 1
    },
    ["Stump Field"] = {
        ["Pineapple Patch"] = 1,
        ["Clover Field"] = 1,
        ["Mountain Top Field"] = 0.5
    },
    ["Strawberry Field"] = {
        ["Cactus Field"] = 1,
        ["Spider Field"] = 1,
        ["Rose Field"] = 0.5,
        ["Sunflower Field"] = 0.5,
        ["Mushroom Field"] = 0.5,
        ["Dandelion Field"] = 0.5
    },
    ["Cactus Field"] = {
        ["Pumpkin Patch"] = 1,
        ["Pine Tree Forest"] = 1,
        ["Strawberry Field"] = 1,
        ["Mountain Top Field"] = 0.25
    },
    ["Pumpkin Patch"] = {
        ["Mountain Top Field"] = 0.5,
        ["Pine Tree Forest"] = 1,
        ["Cactus Field"] = 1
    },
    ["Pine Tree Forest"] = {
        ["Rose Field"] = 1,
        ["Pumpkin Patch"] = 1,
        ["Cactus Field"] = 0.5,
        ["Mountain Top Field"] = 0.25
    },
    ["Mountain Top Field"] = {
        ["Stump Field"] = 1,
        ["Clover Field"] = 1,
        ["Pine Tree Forest"] = 1,
        ["Coconut Field"] = 0.5,
        ["Cactus Field"] = 0.25,
        ["Pepper Patch"] = 0.25
    },
    ["Ant Field"] = {
        ["Dandelion Field"] = 1,
        ["Clover Field"] = 1
    },
    ["Rose Field"] = {
        ["Sunflower Field"] = 1,
        ["Pine Tree Forest"] = 1,
        ["Coconut Field"] = 1,
        ["Mushroom Field"] = 0.5
    },
    ["Coconut Field"] = {
        ["Pepper Patch"] = 1,
        ["Sunflower Field"] = 1,
        ["Rose Field"] = 0.5,
        ["Dandelion Field"] = 0.5
    },
    ["Pepper Patch"] = {
        ["Coconut Field"] = 1,
        ["Sunflower Field"] = 0.5,
        ["Rose Field"] = 0.25
    }
};
local v4 = {
    Validate = function(p2) -- Line: 8, Name: Validate
        return p2.Type == "Rain Call";
    end,

    Sound = function(p3) -- Line: 14, Name: Sound
        return nil;
    end
};

for i, v in pairs(u1) do
    local v5 = v;
    local v6 = i;

    for i2, _ in pairs(u1) do
        if v6 ~= i2 then
            if i2 ~= "Ant Field" and not v5[i2] then
                v5[i2] = 0.125;
            end;
        end;
    end;
end;

function v4.Effect(u7, p8) -- Line: 297
    -- upvalues: u1 (copy)
    local FlowerTools = require(game.ServerStorage.FlowerTools);
    local CloudManager = require(game.ServerStorage.CloudManager);
    local PlayerTools = require(game.ServerStorage.PlayerTools);
    local v9 = FlowerTools:PosToZone(u7.Pos, 15);

    if not v9 then
        return;
    end;

    local u10 = u1[v9.Name];

    if not u10 then
        return;
    end;

    if not (u7.Bee and u7.Bee.File) then
        return;
    end;

    local Player = p8.Player;
    local Lvl = u7.Bee.File.Lvl;
    local Position = PlayerTools.GetPosition(Player);

    if not Position then
        return;
    end;

    task.spawn(function() -- Line: 333
        -- upvalues: Lvl (copy), FlowerTools (copy), PlayerTools (copy), u10 (copy), CloudManager (copy), Position (copy), Player (copy), u7 (copy)
        task.wait();
        FlowerTools:GetZonesByID();
        local PlayerFlowerZoneMap = PlayerTools.GetPlayerFlowerZoneMap();
        local v11 = {};
        local v12 = {};
        local v13 = 0;
        local v14 = {};

        for i, v in pairs(u10) do
            local Zone = FlowerTools:GetZone(i);

            if Zone and not (Zone.Challenge or (Zone.Name == "Hub Field" or CloudManager.NumCloudsInZone(Zone) >= 6)) then
                local v15 = v;
                local v16 = i;
                local v17 = {};

                for i2, v2 in pairs(PlayerFlowerZoneMap) do
                    if v2.Name == v16 then
                        table.insert(v17, i2);
                    end;
                end;

                if #v17 > 0 then
                    v11[v16] = v17;
                    v15 = math.max(1, v15 * 4);
                end;

                v12[v16] = v15;
                v13 = v13 + v15;
                table.insert(v14, Zone);
            end;
        end;

        if #v14 <= 0 then
            return;
        end;

        local v18 = math.random() * v13;
        local v19 = nil;

        for _, v in ipairs(v14) do
            v18 = v18 - v12[v.Name];

            if v18 <= 0 then
                v19 = v;
                break;
            end;
        end;

        local v20 = v19.VectorPos(0.25 + math.random() * 0.5, 0.25 + math.random() * 0.5);
        CloudManager.Create("Drizzle", v20, 60 + (Lvl - 1) * 10);
        local v21 = script.Gust:Clone();
        v21.CFrame = CFrame.new(Position + Vector3.new(0, 4, 0) + (Position - v20).Unit * 10, v20);
        v21.Parent = game.Workspace.Particles;
        require(game.ServerStorage.SoundTools).Play(script.GustSound:Clone(), Position, 4);
        local v22 = game:GetService("TweenService"):Create(v21, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = v20
        });
        v22:Play();
        PlayerTools.Alert(Player, "🌧️ Windy Bee summoned a Cloud in the " .. v19.Name .. " 🌧️", "White", true);

        if v11[v19.Name] then
            for _, v in ipairs(v11[v19.Name]) do
                PlayerTools.Alert(v, "🌧️ " .. Player.Name .. "\'s Windy Bee summoned a Cloud in this field 🌧️", "White", true);
            end;
        end;

        task.wait(0.3);
        local Sound = Instance.new("Sound");
        Sound.SoundId = "rbxassetid://3175780163";
        Sound.Volume = 2;
        require(game.ServerStorage.SoundTools).Play(Sound, u7.Pos, 6);
        task.wait(1.7);
        v21:Destroy();
        v22:Destroy();
    end);
end;

function v4.Description(p23) -- Line: 463
    return "";
end;

function v4.Visuals(p24) -- Line: 469
    local script_Icon = script.Icon;

    return Color3.fromRGB(159, 177, 197), script_Icon.Texture, Color3.fromRGB(255, 255, 255), false;
end;

return v4;