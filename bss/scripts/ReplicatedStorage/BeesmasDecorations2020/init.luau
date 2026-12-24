-- Decompiled with Potassium's decompiler.

local u1 = {};
local v2 = {};

for i, v in pairs({
    MotherBearXmas26 = {
        Toy = "Gingerbread House"
    },
    BrownBearXmas26 = {
        Toy = "Stockings"
    },
    PolarBearXmas26 = {
        Toy = "Beesmas Feast",
        OrbRadius = 25
    },
    ScienceBearXmas26 = {
        Toy = "Beesmas Lights Switch",
        OrbRadius = 100,

        OnComplete = function() -- Line: 25, Name: OnComplete
            require(script.BeesmasLightsScript)();
        end
    },
    BuckoXmas26 = {
        Toy = "Snow Machine"
    },
    RileyXmas26 = {
        Toy = "Honeyday Candles"
    },
    BlackBearXmas26 = {
        Toy = "Honey Wreath"
    },
    PandaBearXmas26 = {
        Toy = "Snowbear"
    },
    OnettXmas26 = {
        Toy = "Onett\'s Lid Art"
    },
    GummyBearXmas26 = {
        Toy = "Gummy Beacon"
    },
    HoneyBeeXmas26 = {
        Toy = "Honey Bee Wreath"
    },
    SpiritBearXmas26 = {
        Toy = "Galentines Shrine"
    },
    StickBugXmas26 = {
        Toy = "Festive Nymphs"
    },
    BBMXmas25 = {
        Toy = "Naughty List"
    },
    DapperBearXmas26 = {
        Toy = "Samovar"
    },
    RoboBearXmas26 = {
        Toy = "Robo Party Cake"
    }
}) do
    local v3 = game.Workspace.Toys:FindFirstChild(v.Toy);

    if v3 then
        v.Toy = v3;
        u1[i] = v;
    end;
end;

local u4 = {};

function v2.ClientInit() -- Line: 95
    -- upvalues: u1 (copy), u4 (copy)
    local v5 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v5 then
        return;
    end;

    local StatReqs = require(game.ReplicatedStorage.StatReqs);

    for i, v in pairs(u1) do
        local v6 = StatReqs.Check(v5, {
            Type = "Completed Quests",
            Quests = { i }
        });
        local Toy = v.Toy;

        if v6 then
            if Toy:FindFirstChild("ModelBefore") then
                Toy.ModelBefore:Destroy();
            end;

            if v.OnComplete then
                v.OnComplete();
            end;
        elseif Toy:FindFirstChild("ModelAfter") then
            local v7 = Toy.ModelAfter:Clone();
            u4.Parent = script;
            u4[i] = v7;
            Toy.ModelAfter:Destroy();
        end;
    end;
end;

function v2.AnimateAnticipation(p8, p9) -- Line: 147
    -- upvalues: u1 (copy), u4 (copy)
    local v10 = u1[p8];

    if not v10 then
        return;
    end;

    local Toy = v10.Toy;
    local v11 = u4[p8];
    game:GetService("ContentProvider"):PreloadAsync({ v11 });
    local SparkleBox = v11.SparkleBox;
    SparkleBox.Parent = Toy;
    SparkleBox.Sparkles.Rate = 30;
    script.Sleighbells:Play();
end;

function v2.AnimateCompletion(p12, p13) -- Line: 171
    -- upvalues: u1 (copy), u4 (copy)
    local v14 = u1[p12];

    if not v14 then
        return;
    end;

    local Toy = v14.Toy;
    local v15 = u4[p12];
    script.XmasBell:Play();

    if Toy:FindFirstChild("SparkleBox") then
        require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
            Dur = 0.9,
            Pos = Toy.SparkleBox.Position,
            Radius = v14.OrbRadius or 16,
            Color = Color3.fromRGB(239, 241, 150)
        });
    end;

    if Toy:FindFirstChild("ModelBefore") then
        Toy.ModelBefore:Destroy();
    end;

    if v15 then
        v15.Parent = Toy;
    end;

    if v14.OnComplete then
        v14.OnComplete();
    end;
end;

return v2;