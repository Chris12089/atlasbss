-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = { "Sunflower Field", "Dandelion Field" };
local u3 = {
    [4] = "Hatching Eggs",
    [5] = "Hatching Eggs"
};
local u4 = {
    Reward = {
        Title = "Your Reward",
        Item = "RoyalJelly",
        Text = "Nice job! Here\'s a reward: a Royal Jelly. Go pick it up!"
    },
    JellyWhat = {
        Title = "Royal Jelly",
        Item = "RoyalJelly",
        Text = "Royal Jelly transforms a bee into a random Rare, Epic, Legendary, or Mythic bee!"
    },
    JellyHow = {
        Title = "Royal Jelly",
        Item = "RoyalJelly",
        Text = "Open the Egg menu, then click and drag the Royal Jelly onto your Basic Bee."
    }
};
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
u1.Enabled = true;
u1.GraduateAtHoney = 250000;
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;
local LocalPlayer = Players.LocalPlayer;
local u9 = nil;
local u10 = nil;
local u11 = 0;
local u12 = nil;
local u13 = false;
local u14 = false;
local u15 = false;
local u16 = false;
local u17 = 0;
local u18 = nil;
local u19 = nil;
local u20 = nil;
local u21 = {};
local u22 = 1;
local u23 = 0;
local u24 = false;
local u25 = 0;
local u26 = 0;
local u27 = {};
local u28 = {};
local u29 = false;
local u30 = nil;
local u31 = {};
local u32 = {};
local u33 = false;
local u34 = {
    State = nil,
    Pos = nil,
    AskedAt = 0,
    Asking = false
};
local u35 = nil;
local u36 = false;
local u37 = false;
local u38 = nil;
local u39 = nil;
local u40 = 0;
local u41 = {};

local function total(p42) -- Line: 211
    local v43 = 0;

    if type(p42) == "table" then
        for _, v in pairs(p42) do
            if type(v) == "number" then
                v43 = v43 + v;
            end;
        end;
    end;

    return v43;
end;

local function commas(p44) -- Line: 221
    local math_floor_ret = math.floor(p44);
    local v45 = tostring(math_floor_ret);
    local v46;

    repeat
        v45, v46 = v45:gsub("^(%d+)(%d%d%d)", "%1,%2");
    until v46 == 0;

    return v45;
end;

function u41.Stats() -- Line: 230
    -- upvalues: u12 (ref)
    local success, result = pcall(function() -- Line: 231
        -- upvalues: u12 (ref)
        return u12:Get();
    end);

    if not (success and (type(result) == "table" and result)) then
        result = nil;
    end;

    return result;
end;

function u41.Root() -- Line: 235
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    return Character;
end;

function u41.Hive() -- Line: 240
    -- upvalues: LocalPlayer (copy)
    local Honeycomb = LocalPlayer:FindFirstChild("Honeycomb");

    return Honeycomb and Honeycomb.Value or nil;
end;

local function coreStat(p47) -- Line: 245
    -- upvalues: LocalPlayer (copy)
    local CoreStats = LocalPlayer:FindFirstChild("CoreStats");

    if CoreStats then
        CoreStats = CoreStats:FindFirstChild(p47);
    end;

    return CoreStats and CoreStats.Value or 0;
end;

local u48 = nil;

function u41.Honey() -- Line: 251
    -- upvalues: u48 (ref), LocalPlayer (copy)
    local v49 = u48;

    if not v49 then
        local CoreStats = LocalPlayer:FindFirstChild("CoreStats");

        if CoreStats then
            CoreStats = CoreStats:FindFirstChild("Honey");
        end;

        v49 = CoreStats and CoreStats.Value or 0;
    end;

    return v49;
end;

function u41.Pollen() -- Line: 252
    -- upvalues: LocalPlayer (copy)
    local CoreStats = LocalPlayer:FindFirstChild("CoreStats");

    if CoreStats then
        CoreStats = CoreStats:FindFirstChild("Pollen");
    end;

    return CoreStats and CoreStats.Value or 0;
end;

function u41.Capacity() -- Line: 253
    -- upvalues: LocalPlayer (copy)
    local CoreStats = LocalPlayer:FindFirstChild("CoreStats");

    if CoreStats then
        CoreStats = CoreStats:FindFirstChild("Capacity");
    end;

    return math.max(1, CoreStats and CoreStats.Value or 0);
end;

local u50 = nil;

local function isEgg(p51) -- Line: 257
    -- upvalues: u50 (ref)
    if u50 == nil then
        local success, result = pcall(require, game.ReplicatedStorage.EggTypes);
        u50 = success and result and result or false;
    end;

    if not u50 then
        return true;
    end;

    local success, result = pcall(u50.Get, p51);

    if success then
        if type(result) == "table" then
            success = result.TrueEgg == true;
        else
            success = false;
        end;
    end;

    return success;
end;

function u41.Hatched() -- Line: 268
    -- upvalues: u41 (copy), u50 (ref)
    local v52 = u41.Stats();
    local v53 = v52 and v52.Totals and v52.Totals.EggUses;
    local v54 = 0;

    if type(v53) == "table" then
        for i, v in pairs(v53) do
            if type(v) == "number" then
                if u50 == nil then
                    local success, result = pcall(require, game.ReplicatedStorage.EggTypes);
                    u50 = success and result and result or false;
                end;

                local v55;

                if u50 then
                    local v56;
                    v55, v56 = pcall(u50.Get, i);

                    if v55 then
                        if type(v56) == "table" then
                            v55 = v56.TrueEgg == true;
                        else
                            v55 = false;
                        end;
                    end;
                else
                    v55 = true;
                end;

                if v55 then
                    v54 = v54 + v;
                end;
            end;
        end;
    end;

    return v54;
end;

function u41.Used(p57) -- Line: 281
    -- upvalues: u41 (copy)
    local v58 = u41.Stats();
    local v59 = v58 and v58.Totals and v58.Totals.EggUses;

    return type(v59) == "table" and (type(v59[p57]) == "number" and v59[p57]) or 0;
end;

function u41.Holding(p60) -- Line: 287
    -- upvalues: u41 (copy)
    local v61 = u41.Stats();

    if v61 then
        v61 = v61.Eggs;
    end;

    return type(v61) == "table" and (type(v61[p60]) == "number" and v61[p60]) or 0;
end;

function u41.MadeHoney() -- Line: 294
    -- upvalues: u41 (copy)
    local v62 = u41.Stats();

    if v62 then
        v62 = v62.Totals;
    end;

    if not v62 then
        return false;
    end;

    local ConvertedAtHive = v62.ConvertedAtHive;

    if type(v62.Pollen) == "table" and v62.Pollen.ConvertedAtHive then
        ConvertedAtHive = v62.Pollen.ConvertedAtHive;
    end;

    if type(ConvertedAtHive) == "number" then
        return ConvertedAtHive > 0;
    end;

    return (v62.Honey or 0) > 0;
end;

function u41.Collected() -- Line: 307
    -- upvalues: u41 (copy)
    if u41.Pollen() > 0 or u41.MadeHoney() then
        return true;
    end;

    local v63 = u41.Stats();
    local v64 = v63 and v63.Totals and v63.Totals.Pollen;

    if type(v64) ~= "table" then
        local v65;

        if type(v64) == "number" then
            v65 = v64 > 0;
        else
            v65 = false;
        end;

        return v65;
    end;

    local v66 = 0;

    if type(v64) == "table" then
        for _, v in pairs(v64) do
            if type(v) == "number" then
                v66 = v66 + v;
            end;
        end;
    end;

    return v66 > 0;
end;

function u41.MetBlackBear() -- Line: 316
    -- upvalues: u41 (copy)
    local v67 = u41.Stats();
    local v68;

    if v67 == nil or type(v67.NPCs) ~= "table" then
        v68 = false;
    else
        v68 = v67.NPCs["Black Bear"] ~= nil;
    end;

    return v68;
end;

local u69 = nil;

local function quests() -- Line: 325
    -- upvalues: u69 (ref)
    if u69 == nil then
        local success, result = pcall(require, game.ReplicatedStorage.Quests);
        u69 = success and result and result or false;
    end;

    return u69 or nil;
end;

function u41.FirstQuest() -- Line: 333
    -- upvalues: u41 (copy), u69 (ref)
    local u70 = u41.Stats();

    if u69 == nil then
        local success, result = pcall(require, game.ReplicatedStorage.Quests);
        u69 = success and result and result or false;
    end;

    local u71 = u69 or nil;

    if not (u70 and (u71 and type(u70.Quests) == "table")) then
        return "None";
    end;

    local v77, v78, v79, v80, v81 = pcall(function() -- Line: 337
        -- upvalues: u71 (copy), u70 (copy)
        if u71:FlaggedComplete("Sunflower Start", u70) then
            return "Done";
        end;

        local ActiveData = u71:GetActiveData("Sunflower Start", u70);
        local v72 = u71:Get("Sunflower Start");

        if not (ActiveData and v72) then
            return "None";
        end;

        local Progression = u71:GetProgression(v72.Tasks, u70, ActiveData.StartValues);
        local v73 = true;

        for _, v in ipairs(Progression) do
            if v[1] < 1 then
                v73 = false;
            end;
        end;

        local v74 = Progression[1];
        local v75;

        if v74 then
            v75 = v74[1];
        else
            v75 = v74;
        end;

        local v76;

        if v74 then
            v76 = v74[2];
        else
            v76 = v74;
        end;

        if v74 then
            v74 = v74[3];
        end;

        return v73 and "Ready" or "Active", v75, v76, v74;
    end);

    if v77 then
        return v78, v79, v80, v81;
    end;

    return "None";
end;

function u41.AskReward(p82) -- Line: 357
    -- upvalues: u33 (ref), u34 (copy)
    if u33 or u34.Asking or os.clock() - u34.AskedAt < (p82 and 0.6 or 2) then
        return;
    end;

    u34.Asking = true;
    task.spawn(function() -- Line: 360
        -- upvalues: u34 (ref)
        local success, result = pcall(function() -- Line: 361
            return require(game.ReplicatedStorage.Events).ClientCall("GuidedTutorialReward");
        end);
        u34.Asking = false;
        u34.AskedAt = os.clock();

        if success and type(result) == "table" then
            local Pos = result.Pos;
            u34.State = result.State;
            u34.Pos = Pos;
        end;
    end);
end;

function u41.RewardGiven() -- Line: 372
    -- upvalues: u34 (copy), u41 (copy)
    if u34.State == "Given" then
        return true;
    end;

    local v83 = u41.Stats();
    local v84;

    if v83 == nil or type(v83.Flags) ~= "table" then
        v84 = false;
    else
        v84 = v83.Flags.GuidedTutorialRoyalJelly == true;
    end;

    return v84;
end;

function u41.MonsterNear(p85) -- Line: 379
    -- upvalues: u41 (copy)
    local Monsters = workspace:FindFirstChild("Monsters");
    local v86 = u41.Root();

    if not (Monsters and v86) then
        return false;
    end;

    for _, child in ipairs(Monsters:GetChildren()) do
        local success, result = pcall(function() -- Line: 384
            -- upvalues: child (copy)
            return child:GetPivot().Position;
        end);

        if success and (result - v86.Position).Magnitude <= p85 then
            return true;
        end;
    end;

    return false;
end;

function u41.BoughtBasicEgg() -- Line: 390
    -- upvalues: u41 (copy)
    local v87 = u41.Stats();
    local v88 = v87 and v87.Totals and v87.Totals.Purchases;
    local v89;

    if type(v88) == "table" then
        v89 = v88.Eggs;
    else
        v89 = false;
    end;

    local v90;

    if type(v89) == "table" then
        v90 = (v89.Basic or 0) >= 1;
    else
        v90 = false;
    end;

    return v90;
end;

function u41.BoughtEquipment() -- Line: 398
    -- upvalues: u41 (copy)
    local v91 = u41.Stats();

    if not v91 then
        return false;
    end;

    local function more(p92) -- Line: 401
        local v93;

        if type(p92) == "table" then
            v93 = #p92 > 1;
        else
            v93 = false;
        end;

        return v93;
    end;

    local Collectors = v91.Collectors;
    local v94;

    if type(Collectors) == "table" then
        v94 = #Collectors > 1;
    else
        v94 = false;
    end;

    if not v94 then
        local Backpacks = v91.Backpacks;

        if type(Backpacks) == "table" then
            v94 = #Backpacks > 1;
        else
            v94 = false;
        end;

        if not v94 then
            local Accessories = v91.Accessories;

            if type(Accessories) == "table" then
                v94 = #Accessories > 1;
            else
                v94 = false;
            end;
        end;
    end;

    return v94;
end;

local function shopNamed(p95) -- Line: 405
    local Shops = workspace:FindFirstChild("Shops");

    if Shops then
        Shops = Shops:FindFirstChild(p95);
    end;

    return Shops;
end;

local function honeyCost(u96, u97) -- Line: 411
    -- upvalues: u41 (copy)
    local u98 = u41.Stats();

    if not u98 then
        return nil;
    end;

    local success, result = pcall(function() -- Line: 414
        -- upvalues: u96 (copy), u97 (copy), u98 (copy)
        return require(game.ReplicatedStorage.ItemPackages).GetCost({
            Amount = 1,
            Category = u96,
            Type = u97
        }, u98);
    end);

    if not success or type(result) ~= "table" then
        return nil;
    end;

    if not result[1] then
        if result.Category == "Honey" then
            return result.Amount;
        end;

        return nil;
    end;

    local v99 = 0;

    for _, v in ipairs(result) do
        if v.Category ~= "Honey" then
            return nil;
        end;

        v99 = v99 + (v.Amount or 0);
    end;

    return v99;
end;

function u41.BasicEggCost() -- Line: 431
    -- upvalues: honeyCost (copy)
    return honeyCost("Eggs", "Basic");
end;

function u41.EquipmentCost() -- Line: 436
    -- upvalues: u27 (ref), u41 (copy), honeyCost (copy)
    if u27.EquipmentAt and os.clock() - u27.EquipmentAt < 2 then
        return u27.Equipment;
    end;

    local v100 = nil;
    local v101 = u41.Stats();
    local Shops = workspace:FindFirstChild("Shops");

    if Shops then
        Shops = Shops:FindFirstChild("BasicShop");
    end;

    if Shops then
        Shops = Shops:FindFirstChild("Items");
    end;

    if v101 and Shops then
        local v102 = {};

        for _, v in ipairs({ v101.Collectors, v101.Backpacks, v101.Accessories }) do
            if type(v) == "table" then
                for _, v2 in ipairs(v) do
                    v102[v2] = true;
                end;
            end;
        end;

        for _, child in ipairs(Shops:GetChildren()) do
            local ItemCategory = child:FindFirstChild("ItemCategory");
            local ItemType = child:FindFirstChild("ItemType");

            if ItemCategory and (ItemType and not v102[ItemType.Value]) then
                local v103 = honeyCost(ItemCategory.Value, ItemType.Value);

                if v103 and (v100 == nil or v103 < v100) then
                    v100 = v103;
                end;
            end;
        end;
    end;

    local os_clock_ret = os.clock();
    u27.Equipment = v100;
    u27.EquipmentAt = os_clock_ret;

    return v100;
end;

function u41.CamState() -- Line: 463
    -- upvalues: LocalPlayer (copy)
    local Camera = LocalPlayer.PlayerGui:FindFirstChild("Camera");

    if Camera then
        Camera = Camera:FindFirstChild("CamState");
    end;

    return Camera and Camera.Value or "Default";
end;

function u41.ActiveShop() -- Line: 470
    -- upvalues: LocalPlayer (copy)
    local Camera = LocalPlayer.PlayerGui:FindFirstChild("Camera");

    if Camera then
        Camera = Camera:FindFirstChild("Controllers");
    end;

    if Camera then
        Camera = Camera:FindFirstChild("Shop");
    end;

    if Camera then
        Camera = Camera:FindFirstChild("ActiveShop");
    end;

    return Camera and Camera.Value or nil;
end;

local function onPart(p104, p105) -- Line: 482
    -- upvalues: u41 (copy)
    local v106 = u41.Root();

    if not (p104 and (p104:IsA("BasePart") and v106)) then
        return nil;
    end;

    local v107 = p104.CFrame:PointToObjectSpace(v106.Position);
    local v108 = p104.Size.X / 2;
    local v109 = p104.Size.Z / 2;
    local v110;

    if math.abs(v107.X) <= v108 then
        v110 = math.abs(v107.Z) <= v109;
    else
        v110 = false;
    end;

    local math_max_ret = math.max(0, v108 - p105);
    local math_max_ret2 = math.max(0, v109 - p105);
    local math_clamp_ret = math.clamp(v107.X, -math_max_ret, math_max_ret);
    local math_clamp_ret2 = math.clamp(v107.Z, -math_max_ret2, math_max_ret2);
    local Vector3_new_ret = Vector3.new(math_clamp_ret, 0, math_clamp_ret2);

    return {
        Point = p104.CFrame:PointToWorldSpace(Vector3_new_ret),
        Hidden = v110
    };
end;

function u41.HiveTarget() -- Line: 493
    -- upvalues: u41 (copy)
    local v111 = u41.Hive();

    if v111 then
        v111 = v111:FindFirstChild("Platform");
    end;

    if v111 then
        v111 = v111.Value;
    end;

    if v111 then
        v111 = v111:FindFirstChild("Platform");
    end;

    return v111 and v111:IsA("BasePart") and {
        Point = v111.Position
    } or nil;
end;

function u41.NearHive(p112) -- Line: 502
    -- upvalues: u41 (copy)
    local v113 = u41.HiveTarget();
    local v114 = u41.Root();

    if not (v113 and v114) then
        return false;
    end;

    local v115 = v113.Point - v114.Position;

    return Vector3.new(v115.X, 0, v115.Z).Magnitude <= p112;
end;

function u41.FieldTarget() -- Line: 510
    -- upvalues: u41 (copy), u27 (ref), onPart (copy), u2 (copy)
    local FlowerZones = workspace:FindFirstChild("FlowerZones");
    local v116 = u41.Root();

    if not (FlowerZones and v116) then
        return nil;
    end;

    if u27.Field and (u27.Field.Parent and u27.FieldPoint) then
        local v117 = onPart(u27.Field, 8);
        local v118 = {
            Point = u27.FieldPoint
        };
        local v119;

        if v117 == nil then
            v119 = false;
        else
            v119 = v117.Hidden;
        end;

        v118.Hidden = v119;

        return v118;
    end;

    local v120 = nil;
    local v121 = nil;
    local v122 = nil;

    for _, v in ipairs(u2) do
        local v123 = FlowerZones:FindFirstChild(v);
        local v124;

        if v123 then
            v124 = onPart(v123, 8);
        else
            v124 = v123;
        end;

        if v124 then
            local Magnitude = (v124.Point - v116.Position).Magnitude;

            if v120 == nil or Magnitude < v121 then
                v122 = v123;
                v121 = Magnitude;
                v120 = v124;
            end;
        end;
    end;

    u27.Field = v122;
    local v125;

    if v120 then
        v125 = v120.Point;
    else
        v125 = v120;
    end;

    u27.FieldPoint = v125;

    return v120;
end;

function u41.InField() -- Line: 535
    -- upvalues: onPart (copy)
    local FlowerZones = workspace:FindFirstChild("FlowerZones");

    if not FlowerZones then
        return false;
    end;

    for _, child in ipairs(FlowerZones:GetChildren()) do
        local v126 = child:IsA("BasePart") and onPart(child, 0);

        if v126 and v126.Hidden then
            return true;
        end;
    end;

    return false;
end;

function u41.ZoneTarget(p127) -- Line: 546
    -- upvalues: onPart (copy), u27 (ref)
    local FlowerZones = workspace:FindFirstChild("FlowerZones");

    if FlowerZones then
        FlowerZones = FlowerZones:FindFirstChild(p127);
    end;

    if FlowerZones then
        FlowerZones = onPart(FlowerZones, 8);
    end;

    if not FlowerZones then
        return nil;
    end;

    u27.ZonePoint = u27.ZonePoint or {};
    u27.ZonePoint[p127] = u27.ZonePoint[p127] or FlowerZones.Point;

    return {
        Point = u27.ZonePoint[p127],
        Hidden = FlowerZones.Hidden
    };
end;

function u41.NpcTarget(p128) -- Line: 556
    local NPCs = workspace:FindFirstChild("NPCs");

    if NPCs then
        NPCs = NPCs:FindFirstChild(p128);
    end;

    if NPCs then
        NPCs = NPCs:FindFirstChild("Platform");
    end;

    return NPCs and NPCs:IsA("BasePart") and {
        Point = NPCs.Position
    } or nil;
end;

function u41.ShopTarget(p129) -- Line: 569
    -- upvalues: u41 (copy)
    local Shops = workspace:FindFirstChild("Shops");

    if Shops then
        Shops = Shops:FindFirstChild(p129);
    end;

    if Shops then
        Shops = Shops:FindFirstChild("Floor");
    end;

    if Shops then
        Shops = Shops.Value;
    end;

    local v130 = u41.Root();

    if not (Shops and (Shops:IsA("BasePart") and v130)) then
        return nil;
    end;

    local v131 = v130.Position - Shops.Position;
    local v132;

    if math.abs(v131.X) <= Shops.Size.X / 2 then
        v132 = math.abs(v131.Z) <= Shops.Size.Z / 2;
    else
        v132 = false;
    end;

    return {
        Point = Shops.Position,
        Hidden = v132
    };
end;

local function showing(p133) -- Line: 585
    if not (p133 and p133:IsA("GuiObject")) then
        return false;
    end;

    local v134 = p133;

    while p133 and not p133:IsA("LayerCollector") do
        if p133:IsA("GuiObject") and not p133.Visible then
            return false;
        end;

        p133 = p133.Parent;
    end;

    local v135;

    if p133 == nil then
        v135 = false;
    else
        v135 = p133.Enabled;

        if v135 then
            if v134.AbsoluteSize.X > 1 then
                v135 = v134.AbsoluteSize.Y > 1;
            else
                v135 = false;
            end;
        end;
    end;

    return v135;
end;

local function rectOf(p136) -- Line: 595
    -- upvalues: u9 (ref)
    local v137 = p136.AbsolutePosition - u9.AbsolutePosition;

    return v137.X, v137.Y, p136.AbsoluteSize.X, p136.AbsoluteSize.Y;
end;

local function inView(p138) -- Line: 603
    -- upvalues: u9 (ref), GuiService (copy)
    local v139 = p138.AbsolutePosition + p138.AbsoluteSize / 2;
    local AbsolutePosition = u9.AbsolutePosition;
    local AbsoluteSize = u9.AbsoluteSize;
    local v140 = AbsolutePosition.Y - GuiService:GetGuiInset().Y;

    if v139.X < AbsolutePosition.X or (v139.X > AbsolutePosition.X + AbsoluteSize.X or (v139.Y < v140 or v139.Y > AbsolutePosition.Y + AbsoluteSize.Y)) then
        return false;
    end;

    local Parent = p138.Parent;

    while Parent and not Parent:IsA("LayerCollector") do
        if Parent:IsA("GuiObject") and Parent.ClipsDescendants then
            local AbsolutePosition2 = Parent.AbsolutePosition;
            local AbsoluteSize2 = Parent.AbsoluteSize;

            if v139.X < AbsolutePosition2.X or (v139.Y < AbsolutePosition2.Y or (v139.X > AbsolutePosition2.X + AbsoluteSize2.X or v139.Y > AbsolutePosition2.Y + AbsoluteSize2.Y)) then
                return false;
            end;
        end;

        Parent = Parent.Parent;
    end;

    return true;
end;

local function solid(p141) -- Line: 624
    if p141.BackgroundTransparency < 0.95 then
        return true;
    end;

    local v142 = p141:IsA("ImageLabel") or p141:IsA("ImageButton");

    if v142 then
        if p141.Image == "" then
            v142 = false;
        else
            v142 = p141.ImageTransparency < 0.95;
        end;
    end;

    return v142;
end;

local function onTop(p143) -- Line: 631
    -- upvalues: LocalPlayer (copy)
    local u144 = p143.AbsolutePosition + p143.AbsoluteSize / 2;
    local success, result = pcall(function() -- Line: 633
        -- upvalues: LocalPlayer (ref), u144 (copy)
        return LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(u144.X, u144.Y);
    end);

    if not success then
        return true;
    end;

    for _, v in ipairs(result) do
        if v == p143 or (v:IsDescendantOf(p143) or p143:IsDescendantOf(v)) then
            return true;
        end;

        if v.Name ~= "GuidedTutorial" and (v.Name ~= "GuidedTutorialSpotlight" and v:FindFirstAncestor("GuidedTutorial") == nil) and v:FindFirstAncestor("GuidedTutorialSpotlight") == nil then
            local v145;

            if v.BackgroundTransparency < 0.95 then
                v145 = true;
            else
                v145 = v:IsA("ImageLabel") or v:IsA("ImageButton");

                if v145 then
                    if v.Image == "" then
                        v145 = false;
                    else
                        v145 = v.ImageTransparency < 0.95;
                    end;
                end;
            end;

            if v145 then
                return false;
            end;
        end;
    end;

    return true;
end;

local function spotOf(p146) -- Line: 649
    -- upvalues: inView (copy), onTop (copy), rectOf (copy)
    if inView(p146) and onTop(p146) then
        return rectOf(p146);
    end;

    return nil;
end;

function u41.ActivateSpot(u147) -- Line: 655
    -- upvalues: u9 (ref), showing (copy), spotOf (copy)
    return {
        Side = "Right",
        Key = "Activate " .. u147,

        Get = function() -- Line: 656, Name: Get
            -- upvalues: u9 (ref), showing (ref), u147 (copy), spotOf (ref)
            local ActivateButton = u9:FindFirstChild("ActivateButton");
            local v148;

            if ActivateButton then
                v148 = ActivateButton:FindFirstChild("TextBox");
            else
                v148 = ActivateButton;
            end;

            if v148 and (showing(ActivateButton) and v148.Text == u147) then
                return spotOf(ActivateButton);
            end;
        end
    };
end;

local function menuNamed(p149) -- Line: 665
    -- upvalues: u9 (ref)
    local Menus = u9:FindFirstChild("Menus");

    if Menus then
        Menus = Menus:FindFirstChild("Children");
    end;

    if Menus then
        Menus = Menus:FindFirstChild(p149);
    end;

    return Menus;
end;

function u41.MenuOpen(p150) -- Line: 671
    -- upvalues: u9 (ref), showing (copy)
    local Menus = u9:FindFirstChild("Menus");

    if Menus then
        Menus = Menus:FindFirstChild("Children");
    end;

    if Menus then
        Menus = Menus:FindFirstChild(p150);
    end;

    if Menus and showing(Menus) then
        return Menus.AbsolutePosition.X - u9.AbsolutePosition.X > -Menus.AbsoluteSize.X * 0.5;
    end;

    return false;
end;

function u41.MenuEdge() -- Line: 678
    -- upvalues: u9 (ref), showing (copy)
    local Menus = u9:FindFirstChild("Menus");

    if Menus then
        Menus = Menus:FindFirstChild("Children");
    end;

    local v151 = 0;

    if Menus then
        for _, child in ipairs(Menus:GetChildren()) do
            if child:IsA("GuiObject") and showing(child) then
                local v152 = child.AbsolutePosition.X - u9.AbsolutePosition.X;

                if v152 < 50 then
                    v151 = math.max(v151, v152 + child.AbsoluteSize.X);
                end;
            end;
        end;
    end;

    return v151;
end;

function u41.TabSpot(u153) -- Line: 695
    -- upvalues: u9 (ref), showing (copy), spotOf (copy)
    return {
        Key = u153 .. " Tab",

        Get = function() -- Line: 696, Name: Get
            -- upvalues: u9 (ref), u153 (copy), showing (ref), spotOf (ref)
            local Menus = u9:FindFirstChild("Menus");

            if Menus then
                Menus = Menus:FindFirstChild("ChildTabs");
            end;

            if Menus then
                Menus = Menus:FindFirstChild(u153 .. " Tab");
            end;

            if Menus and showing(Menus) then
                return spotOf(Menus);
            end;
        end
    };
end;

function u41.ItemSpot(p154, u155, u156) -- Line: 708
    -- upvalues: u9 (ref), showing (copy), inView (copy), spotOf (copy)
    return {
        Key = p154,

        Get = function() -- Line: 709, Name: Get
            -- upvalues: u9 (ref), showing (ref), inView (ref), u155 (copy), u156 (copy), spotOf (ref)
            local Menus = u9:FindFirstChild("Menus");

            if Menus then
                Menus = Menus:FindFirstChild("Children");
            end;

            if Menus then
                Menus = Menus:FindFirstChild("Eggs");
            end;

            if Menus then
                Menus = Menus:FindFirstChild("Content");
            end;

            if Menus then
                Menus = Menus:FindFirstChild("EggRows");
            end;

            if not Menus then
                return nil;
            end;

            local v157 = nil;
            local v158 = nil;
            local v159 = nil;

            for _, child in ipairs(Menus:GetChildren()) do
                local EggSlot = child:FindFirstChild("EggSlot");
                local TypeName = child:FindFirstChild("TypeName");

                if EggSlot and (TypeName and (TypeName:IsA("TextLabel") and (showing(EggSlot) and inView(EggSlot)))) then
                    local table_find_ret = table.find(u155, TypeName.Text);

                    if table_find_ret then
                        if v157 == nil or table_find_ret < v157 then
                            v159 = EggSlot;
                            v157 = table_find_ret;
                        end;
                    elseif u156 and (not v158 and string.sub(TypeName.Text, -4) == " Egg") then
                        v158 = EggSlot;
                    end;
                end;
            end;

            local v160 = v159 or v158;

            if v160 then
                return spotOf(v160);
            end;
        end
    };
end;

function u41.EggSpot() -- Line: 735
    -- upvalues: u41 (copy)
    return u41.ItemSpot("Egg", { "Basic Bee Egg", "Basic Egg" }, true);
end;

function u41.JellySpot() -- Line: 739
    -- upvalues: u41 (copy)
    return u41.ItemSpot("Royal Jelly", { "Royal Jelly" }, false);
end;

function u41.Dragging() -- Line: 745
    -- upvalues: u36 (ref), u35 (ref)
    if u36 then
        return true;
    end;

    local v161;

    if u35 == nil then
        v161 = false;
    else
        v161 = os.clock() - u35 >= 0.15;
    end;

    return v161;
end;

local function slotInView(p162) -- Line: 753
    -- upvalues: u41 (copy), u9 (ref)
    local v163 = u41.Hive();

    if v163 then
        v163 = v163:FindFirstChild("Cells");
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (v163 and workspace_CurrentCamera) then
        return false;
    end;

    local AbsoluteSize = u9.AbsoluteSize;

    for _, child in ipairs(v163:GetChildren()) do
        local CellLocked = child:FindFirstChild("CellLocked");
        local CellType = child:FindFirstChild("CellType");
        local Backplate = child:FindFirstChild("Backplate");

        if CellType and (Backplate and Backplate:IsA("BasePart")) and p162(CellType.Value, CellLocked == nil and true or CellLocked.Value == true) then
            local v164, v165 = workspace_CurrentCamera:WorldToScreenPoint(Backplate.Position);

            if v165 and (v164.X > 0 and (v164.X < AbsoluteSize.X and (v164.Y > 0 and v164.Y < AbsoluteSize.Y))) then
                return true;
            end;
        end;
    end;

    return false;
end;

function u41.HiveInView() -- Line: 772
    -- upvalues: slotInView (copy)
    return slotInView(function(p166, p167) -- Line: 773
        local v168;

        if p166 == "Empty" then
            v168 = not p167;
        else
            v168 = false;
        end;

        return v168;
    end);
end;

function u41.HasBee(p169) -- Line: 777
    -- upvalues: u41 (copy)
    local v170 = u41.Hive();

    if v170 then
        v170 = v170:FindFirstChild("Cells");
    end;

    if not v170 then
        return false;
    end;

    for _, child in ipairs(v170:GetChildren()) do
        local CellType = child:FindFirstChild("CellType");

        if CellType and CellType.Value == p169 then
            return true;
        end;
    end;

    return false;
end;

local function isJellySlot(p171) -- Line: 790
    -- upvalues: u41 (copy)
    if u41.HasBee("BasicBee") then
        return p171 == "BasicBee";
    end;

    return p171 ~= "Empty";
end;

function u41.BeeInView() -- Line: 795
    -- upvalues: slotInView (copy), u41 (copy)
    return slotInView(function(p172) -- Line: 796
        -- upvalues: u41 (ref)
        if u41.HasBee("BasicBee") then
            return p172 == "BasicBee";
        end;

        return p172 ~= "Empty";
    end);
end;

function u41.HiveViewSpot(p173) -- Line: 801
    -- upvalues: u9 (ref), showing (copy), spotOf (copy)
    local u174 = p173 and "Exit Hive View" or "View Hive";

    return {
        Side = "Right",
        Key = u174,

        Get = function() -- Line: 803, Name: Get
            -- upvalues: u9 (ref), showing (ref), u174 (copy), spotOf (ref)
            local HiveViewButton = u9:FindFirstChild("HiveViewButton");

            if not (HiveViewButton and showing(HiveViewButton)) then
                return nil;
            end;

            local v175 = HiveViewButton:IsA("TextButton") and HiveViewButton.Text == u174;

            if not v175 then
                for _, descendant in ipairs(HiveViewButton:GetDescendants()) do
                    if (descendant:IsA("TextLabel") or descendant:IsA("TextButton")) and descendant.Text == u174 then
                        v175 = true;
                        break;
                    end;
                end;
            end;

            if v175 then
                return spotOf(HiveViewButton);
            end;

            return nil;
        end
    };
end;

local function slotsSpot(p176, u177) -- Line: 822
    -- upvalues: u41 (copy)
    return {
        Padding = 6,
        Key = p176,

        Get = function() -- Line: 823, Name: Get
            -- upvalues: u41 (ref), u177 (copy)
            local v178 = u41.Hive();

            if v178 then
                v178 = v178:FindFirstChild("Cells");
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;

            if not (v178 and workspace_CurrentCamera) then
                return nil;
            end;

            local v179 = nil;
            local v180 = nil;
            local v181 = nil;
            local v182 = nil;

            for _, child in ipairs(v178:GetChildren()) do
                local CellType = child:FindFirstChild("CellType");
                local Backplate = child:FindFirstChild("Backplate");

                if CellType and (Backplate and (Backplate:IsA("BasePart") and u177(CellType.Value, Backplate))) then
                    local v183 = Backplate.Size / 2;

                    for i = -1, 1, 2 do
                        local v184 = i;

                        for i2 = -1, 1, 2 do
                            local v185 = i2;

                            for i3 = -1, 1, 2 do
                                local v186, v187 = workspace_CurrentCamera:WorldToScreenPoint((Backplate.CFrame:PointToWorldSpace((Vector3.new(v183.X * v184, v183.Y * v185, v183.Z * i3)))));
                                local v188;

                                if v187 then
                                    v179 = math.min(v179 or v186.X, v186.X);
                                    v182 = math.min(v182 or v186.Y, v186.Y);
                                    v180 = math.max(v180 or v186.X, v186.X);
                                    v181 = math.max(v181 or v186.Y, v186.Y);
                                    v188 = i3;
                                else
                                    v188 = i3;
                                end;
                            end;
                        end;
                    end;
                end;
            end;

            if v179 then
                return v179, v182, v180 - v179, v181 - v182;
            end;

            return nil;
        end
    };
end;

function u41.HiveSlotsSpot() -- Line: 856
    -- upvalues: u41 (copy)
    local function u192(p189, p190) -- Line: 857
        local v191;

        if p189 == "Empty" then
            v191 = p190.Material == Enum.Material.Neon;
        else
            v191 = false;
        end;

        return v191;
    end;

    return {
        Key = "Hive Slots",
        Padding = 6,

        Get = function() -- Line: 823, Name: Get
            -- upvalues: u41 (ref), u192 (copy)
            local v193 = u41.Hive();

            if v193 then
                v193 = v193:FindFirstChild("Cells");
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;

            if not (v193 and workspace_CurrentCamera) then
                return nil;
            end;

            local v194 = nil;
            local v195 = nil;
            local v196 = nil;
            local v197 = nil;

            for _, child in ipairs(v193:GetChildren()) do
                local CellType = child:FindFirstChild("CellType");
                local Backplate = child:FindFirstChild("Backplate");

                if CellType and (Backplate and (Backplate:IsA("BasePart") and u192(CellType.Value, Backplate))) then
                    local v198 = Backplate.Size / 2;

                    for i = -1, 1, 2 do
                        local v199 = i;

                        for i2 = -1, 1, 2 do
                            local v200 = i2;

                            for i3 = -1, 1, 2 do
                                local v201, v202 = workspace_CurrentCamera:WorldToScreenPoint((Backplate.CFrame:PointToWorldSpace((Vector3.new(v198.X * v199, v198.Y * v200, v198.Z * i3)))));
                                local v203;

                                if v202 then
                                    v194 = math.min(v194 or v201.X, v201.X);
                                    v197 = math.min(v197 or v201.Y, v201.Y);
                                    v196 = math.max(v196 or v201.X, v201.X);
                                    v195 = math.max(v195 or v201.Y, v201.Y);
                                    v203 = i3;
                                else
                                    v203 = i3;
                                end;
                            end;
                        end;
                    end;
                end;
            end;

            if v194 then
                return v194, v197, v196 - v194, v195 - v197;
            end;

            return nil;
        end
    };
end;

function u41.JellySlotsSpot() -- Line: 863
    -- upvalues: u41 (copy)
    local function u205(p204) -- Line: 864
        -- upvalues: u41 (ref)
        if u41.HasBee("BasicBee") then
            return p204 == "BasicBee";
        end;

        return p204 ~= "Empty";
    end;

    return {
        Key = "Jelly Slots",
        Padding = 6,

        Get = function() -- Line: 823, Name: Get
            -- upvalues: u41 (ref), u205 (copy)
            local v206 = u41.Hive();

            if v206 then
                v206 = v206:FindFirstChild("Cells");
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;

            if not (v206 and workspace_CurrentCamera) then
                return nil;
            end;

            local v207 = nil;
            local v208 = nil;
            local v209 = nil;
            local v210 = nil;

            for _, child in ipairs(v206:GetChildren()) do
                local CellType = child:FindFirstChild("CellType");
                local Backplate = child:FindFirstChild("Backplate");

                if CellType and (Backplate and (Backplate:IsA("BasePart") and u205(CellType.Value, Backplate))) then
                    local v211 = Backplate.Size / 2;

                    for i = -1, 1, 2 do
                        local v212 = i;

                        for i2 = -1, 1, 2 do
                            local v213 = i2;

                            for i3 = -1, 1, 2 do
                                local v214, v215 = workspace_CurrentCamera:WorldToScreenPoint((Backplate.CFrame:PointToWorldSpace((Vector3.new(v211.X * v212, v211.Y * v213, v211.Z * i3)))));
                                local v216;

                                if v215 then
                                    v207 = math.min(v207 or v214.X, v214.X);
                                    v210 = math.min(v210 or v214.Y, v214.Y);
                                    v209 = math.max(v209 or v214.X, v214.X);
                                    v208 = math.max(v208 or v214.Y, v214.Y);
                                    v216 = i3;
                                else
                                    v216 = i3;
                                end;
                            end;
                        end;
                    end;
                end;
            end;

            if v207 then
                return v207, v210, v209 - v207, v208 - v210;
            end;

            return nil;
        end
    };
end;

function u41.MeterSpot() -- Line: 869
    -- upvalues: u9 (ref), showing (copy), spotOf (copy)
    return {
        Key = "Pollen Meter",

        Get = function() -- Line: 870, Name: Get
            -- upvalues: u9 (ref), showing (ref), spotOf (ref)
            local MeterHUD = u9:FindFirstChild("MeterHUD");

            if MeterHUD then
                MeterHUD = MeterHUD:FindFirstChild("PollenMeter");
            end;

            if MeterHUD and showing(MeterHUD) then
                return spotOf(MeterHUD);
            end;
        end
    };
end;

function u41.ShopSpot(u217, u218) -- Line: 882
    -- upvalues: u41 (copy), u9 (ref), showing (copy), spotOf (copy), inView (copy), onTop (copy)
    local Shops = workspace:FindFirstChild("Shops");

    if Shops then
        Shops = Shops:FindFirstChild(u217);
    end;

    local u219 = u41.ActivateSpot("Open Shop");
    local u220 = {
        Key = u217 .. " " .. u218
    };

    function u220.Get() -- Line: 886
        -- upvalues: u220 (copy), u41 (ref), u217 (copy), u219 (copy), Shops (copy), u9 (ref), showing (ref), u218 (copy), spotOf (ref), inView (ref), onTop (ref)
        u220.Side = nil;
        local v221 = u41.ActiveShop();

        if v221 == nil then
            local v222 = u41.ShopTarget(u217);

            if not (v222 and v222.Hidden) then
                return nil;
            end;

            u220.Side = u219.Side;

            return u219.Get();
        end;

        if v221 ~= Shops then
            return nil;
        end;

        local Shop = u9:FindFirstChild("Shop");

        if Shop then
            Shop = Shop:FindFirstChild("Scroller");
        end;

        if not (Shop and showing(Shop)) then
            return nil;
        end;

        if u218 == "Buy" then
            local BuyButton = Shop:FindFirstChild("BuyButton");

            if BuyButton and showing(BuyButton) then
                return spotOf(BuyButton);
            end;

            return nil;
        end;

        local v223, v224, v225, v226;

        if inView(Shop) and onTop(Shop) then
            local v227 = Shop.AbsolutePosition - u9.AbsolutePosition;
            v223 = v227.X;
            v224 = v227.Y;
            v225 = Shop.AbsoluteSize.X;
            v226 = Shop.AbsoluteSize.Y;
        else
            v223 = nil;
            v225 = nil;
            v224 = nil;
            v226 = nil;
        end;

        if not v223 then
            return nil;
        end;

        for _, v in ipairs({ "LeftButton", "RightButton" }) do
            local v228 = Shop:FindFirstChild(v);

            if v228 and showing(v228) then
                local v229 = v228.AbsolutePosition - u9.AbsolutePosition;
                local X = v229.X;
                local _ = v229.Y;
                local _ = v228.AbsoluteSize.Y;
                local math_max_ret = math.max(v223 + v225, X + v228.AbsoluteSize.X);
                v223 = math.min(v223, X);
                v225 = math_max_ret - v223;
            end;
        end;

        return v223, v224, v225, v226;
    end;

    return u220;
end;

function u41.Earn(p230, p231) -- Line: 924
    -- upvalues: u41 (copy), commas (copy)
    local v232 = u41.Honey();
    local v233 = {
        Text = p230,
        Amount = commas(v232) .. "/" .. commas(p231),
        Fraction = v232 / p231
    };

    if u41.Pollen() >= u41.Capacity() then
        v233.Text = "Backpack full! Go make Honey";
        v233.WalkTo = u41.HiveTarget();
        v233.Spot = u41.ActivateSpot("Make Honey");
    end;

    return v233;
end;

local function hatchGoal(p234, p235) -- Line: 936
    -- upvalues: u41 (copy)
    if p234 <= u41.Hatched() then
        return {
            Done = true
        };
    end;

    local v236 = u41.ActiveShop();

    if v236 ~= nil then
        if p234 > 1 then
            return {
                Text = p235,
                Shop = v236,
                Spot = u41.ActivateSpot("Leave Shop")
            };
        end;

        local Shops = workspace:FindFirstChild("Shops");

        if Shops then
            Shops = Shops:FindFirstChild("EggDispenser");
        end;

        if v236 == Shops then
            return {
                Text = p235,
                Shop = v236,
                Spot = u41.ActivateSpot("Leave Shop")
            };
        end;
    end;

    local v237 = {
        Text = p235,
        WalkTo = u41.HiveTarget()
    };

    if u41.Dragging() then
        v237.Spot = u41.HiveSlotsSpot();

        return v237;
    end;

    if u41.MenuOpen("Eggs") then
        v237.Spot = u41.HiveInView() and u41.EggSpot() or u41.HiveViewSpot();

        return v237;
    end;

    if u41.NearHive(30) then
        v237.Spot = u41.TabSpot("Eggs");
    end;

    return v237;
end;

local function talkToBlackBear(p238) -- Line: 956
    -- upvalues: u41 (copy)
    return {
        Text = p238,
        WalkTo = u41.NpcTarget("Black Bear"),
        Spot = u41.ActivateSpot("Talk to Black Bear")
    };
end;

local function jellyGoal() -- Line: 994
    -- upvalues: u41 (copy), u33 (ref), u25 (ref)
    if u41.Used("RoyalJelly") >= 1 then
        return {
            Done = true
        };
    end;

    if u41.Holding("RoyalJelly") <= 0 and (u33 or u25 >= 3) then
        return {
            Done = true
        };
    end;

    local v239 = {
        Text = u41.HasBee("BasicBee") and "Use the Royal Jelly on your Basic Bee" or "Use the Royal Jelly on a Bee",
        WalkTo = u41.HiveTarget()
    };

    if u41.Dragging() then
        v239.Spot = u41.JellySlotsSpot();

        return v239;
    end;

    if u41.MenuOpen("Eggs") then
        v239.Spot = u41.BeeInView() and u41.JellySpot() or u41.HiveViewSpot();

        return v239;
    end;

    if u41.NearHive(30) then
        v239.Spot = u41.TabSpot("Eggs");
    end;

    return v239;
end;

local u241 = {
    Field = function() -- Line: 1020, Name: Field
        -- upvalues: u41 (copy), u27 (ref)
        u41.FieldTarget();
        local Field = u27.Field;

        return Field and Field.Parent and {
            Key = Field.Name,
            Look = Field.Position,
            Size = math.min(Field.Size.X, Field.Size.Z) / 2
        } or nil;
    end,

    BlackBear = function() -- Line: 1027, Name: BlackBear
        local NPCs = workspace:FindFirstChild("NPCs");

        if NPCs then
            NPCs = NPCs:FindFirstChild("Black Bear");
        end;

        if not NPCs then
            return nil;
        end;

        local u240 = nil;
        pcall(function() -- Line: 1032
            -- upvalues: u240 (ref), NPCs (copy)
            u240 = NPCs:GetPivot().Position;
        end);
        local Platform = NPCs:FindFirstChild("Platform");

        if not u240 and (Platform and Platform:IsA("BasePart")) then
            u240 = Platform.Position;
        end;

        return u240 and {
            Key = "Black Bear",
            Size = 6,
            Look = u240 + Vector3.new(0, 3, 0)
        } or nil;
    end
};

local function shopPlace(u242, u243) -- Line: 1039
    return function() -- Line: 1040
        -- upvalues: u242 (copy), u243 (copy)
        local v244 = u242;
        local Shops = workspace:FindFirstChild("Shops");

        if Shops then
            Shops = Shops:FindFirstChild(v244);
        end;

        if Shops then
            Shops = Shops:FindFirstChild("Floor");
        end;

        if Shops then
            Shops = Shops.Value;
        end;

        return Shops and Shops:IsA("BasePart") and {
            Key = u242,
            Look = Shops.Position + Vector3.new(0, 5, 0),
            Size = u243
        } or nil;
    end;
end;

local u245 = "EggDispenser";
local u246 = 8;

function u241.EggDispenser() -- Line: 1040
    -- upvalues: u245 (copy), u246 (copy)
    local v247 = u245;
    local Shops = workspace:FindFirstChild("Shops");

    if Shops then
        Shops = Shops:FindFirstChild(v247);
    end;

    if Shops then
        Shops = Shops:FindFirstChild("Floor");
    end;

    if Shops then
        Shops = Shops.Value;
    end;

    return Shops and Shops:IsA("BasePart") and {
        Key = u245,
        Look = Shops.Position + Vector3.new(0, 5, 0),
        Size = u246
    } or nil;
end;

function u241.BasicShop() -- Line: 1055
    -- upvalues: u41 (copy)
    local Shops = workspace:FindFirstChild("Shops");

    if Shops then
        Shops = Shops:FindFirstChild("BasicShop");
    end;

    if Shops then
        Shops = Shops:FindFirstChild("Floor");
    end;

    if Shops then
        Shops = Shops.Value;
    end;

    local v248 = u41.Root();

    if not (Shops and (Shops:IsA("BasePart") and v248)) then
        return nil;
    end;

    local v249 = v248.Position - Shops.Position;
    local v250 = Shops.Size.X / 2;
    local v251 = Shops.Size.Z / 2;
    local v252, v253;

    if math.abs(v249.X) / v250 >= math.abs(v249.Z) / v251 then
        local math_sign_ret = math.sign(v249.X);
        v252 = Vector3.new(math_sign_ret, 0, 0);
        v253 = v252 * v250;
    else
        local math_sign_ret = math.sign(v249.Z);
        v252 = Vector3.new(0, 0, math_sign_ret);
        v253 = v252 * v251;
    end;

    return {
        Key = "BasicShop",
        Size = 40,
        Look = Shops.Position + v253 + Vector3.new(0, 11, 0),
        Side = v252
    };
end;

function u241.Reward() -- Line: 1081
    -- upvalues: u34 (copy), u41 (copy)
    if u34.State ~= "Dropped" or not u34.Pos then
        return nil;
    end;

    local v254 = nil;
    local v255 = u41.Hive();

    if v255 then
        v255 = v255:FindFirstChild("Cells");
    end;

    if v255 then
        local v256 = Vector3.new(0, 0, 0);
        local v257 = 0;

        for _, child in ipairs(v255:GetChildren()) do
            local Backplate = child:FindFirstChild("Backplate");

            if Backplate and Backplate:IsA("BasePart") then
                v256 = v256 + Backplate.Position;
                v257 = v257 + 1;
            end;
        end;

        if v257 > 0 then
            local v258 = u34.Pos - v256 / v257;
            local Vector3_new_ret = Vector3.new(v258.X, 0, v258.Z);

            if Vector3_new_ret.Magnitude > 1 then
                v254 = Vector3_new_ret.Unit;
            end;
        end;
    end;

    return {
        Key = "Royal Jelly",
        Size = 0,
        Always = true,
        Look = u34.Pos,
        Side = v254,
        View = {
            Distance = 22,
            Height = 11
        }
    };
end;

local u259 = {
    Monsters = {
        Slides = { 15, 16, 17 },

        When = function() -- Line: 1115, Name: When
            -- upvalues: u41 (copy)
            return u41.MonsterNear(45);
        end
    }
};
local u281 = {
    {
        Name = "Claim a Hive",
        Big = 2,
        Slides = { 1, 2, 3 },

        Goal = function() -- Line: 1166, Name: Goal
            -- upvalues: u41 (copy)
            return u41.Hive() and {
                Done = true
            } or {
                Text = "Claim a Hive",
                Spot = u41.ActivateSpot("Claim Hive")
            };
        end
    },
    {
        Name = "Hatch your Egg",
        Slides = { "G", 4 },

        Goal = function() -- Line: 1172, Name: Goal
            -- upvalues: hatchGoal (copy)
            return hatchGoal(1, "Hatch your Egg");
        end
    },
    {
        Name = "Collect Pollen",
        Slides = { 5, 6 },
        Look = {
            Slide = 6,
            Place = u241.Field
        },

        Goal = function() -- Line: 1177, Name: Goal
            -- upvalues: u41 (copy)
            return u41.Collected() and {
                Done = true
            } or {
                Text = "Collect Pollen in a Field",
                WalkTo = u41.FieldTarget()
            };
        end
    },
    {
        Name = "Fill your Backpack",
        Slides = { 7, 8, 9 },

        Goal = function() -- Line: 1183, Name: Goal
            -- upvalues: u41 (copy), commas (copy), u25 (ref)
            local v260 = u41.Pollen();
            local v261 = u41.Capacity();

            if u41.MadeHoney() or v261 <= v260 then
                return {
                    Done = true
                };
            end;

            local v262 = {
                Text = "Fill your Backpack",
                Amount = commas(v260) .. "/" .. commas(v261),
                Fraction = v260 / v261
            };

            if u25 < 4 then
                v262.Spot = u41.MeterSpot();
            end;

            if not u41.InField() then
                v262.WalkTo = u41.FieldTarget();
            end;

            return v262;
        end
    },
    {
        Name = "Make Honey",
        Slides = { 10, 11 },

        Goal = function() -- Line: 1197, Name: Goal
            -- upvalues: u41 (copy), u27 (ref)
            local v263 = u41.Pollen();

            if u41.MadeHoney() and v263 <= 0 then
                return {
                    Done = true
                };
            end;

            u27.MostPollen = math.max(u27.MostPollen or 0, v263);
            local v264 = u41.Hive();

            if v264 then
                v264 = v264:FindFirstChild("Phase");
            end;

            return v264 and (v264.Value ~= "Idle" and (v263 > 0 and u41.NearHive(15))) and {
                Text = "Your Bees are making Honey",
                Fraction = 1 - v263 / math.max(1, u27.MostPollen)
            } or {
                Text = "Make Honey at the Hive",
                WalkTo = u41.HiveTarget(),
                Spot = u41.ActivateSpot("Make Honey")
            };
        end
    },
    {
        Name = "Talk to Black Bear",
        Slides = { 26, 27, 28 },
        Look = {
            Slide = 26,
            Place = u241.BlackBear
        },

        Goal = function() -- Line: 1215, Name: Goal
            -- upvalues: u41 (copy)
            return u41.FirstQuest() == "None" and {
                Text = "Talk to Black Bear",
                WalkTo = u41.NpcTarget("Black Bear"),
                Spot = u41.ActivateSpot("Talk to Black Bear")
            } or {
                Done = true
            };
        end
    },
    {
        Name = "Open the Quest Menu",
        Soft = true,
        Slides = { 29 },

        Goal = function() -- Line: 1221, Name: Goal
            -- upvalues: u41 (copy), u28 (ref)
            if u41.MenuOpen("Quests") then
                u28.QuestMenu = true;
            end;

            return (u28.QuestMenu or u41.FirstQuest() ~= "Active") and {
                Done = true
            } or {
                Text = "Open the Quest Menu",
                Spot = u41.TabSpot("Quests")
            };
        end
    },
    {
        Name = "Do Black Bear\'s Quest",
        Slides = { 30 },

        Goal = function() -- Line: 1228, Name: Goal
            -- upvalues: u41 (copy), commas (copy)
            local v265, v266, v267, v268 = u41.FirstQuest();

            if v265 == "Ready" or v265 == "Done" then
                return {
                    Done = true
                };
            end;

            if v265 == "None" then
                return {
                    Text = "Talk to Black Bear",
                    WalkTo = u41.NpcTarget("Black Bear"),
                    Spot = u41.ActivateSpot("Talk to Black Bear")
                };
            end;

            local v269 = {
                Text = "Collect Sunflower Field Pollen",
                Fraction = v266
            };

            if v267 and v268 then
                v269.Amount = commas(v267) .. "/" .. commas(v268);
            end;

            if u41.Pollen() < u41.Capacity() then
                v269.WalkTo = u41.ZoneTarget("Sunflower Field");

                return v269;
            end;

            v269.Text = "Backpack full! Go make Honey";
            v269.WalkTo = u41.HiveTarget();
            v269.Spot = u41.ActivateSpot("Make Honey");

            return v269;
        end
    },
    {
        Name = "Return to Black Bear",
        Slides = { 31 },

        Goal = function() -- Line: 1248, Name: Goal
            -- upvalues: u41 (copy)
            local v270 = u41.FirstQuest();

            return v270 == "Done" and {
                Done = true
            } or (v270 == "None" and {
                Text = "Talk to Black Bear",
                WalkTo = u41.NpcTarget("Black Bear"),
                Spot = u41.ActivateSpot("Talk to Black Bear")
            } or {
                Text = "Return to Black Bear",
                WalkTo = u41.NpcTarget("Black Bear"),
                Spot = u41.ActivateSpot("Talk to Black Bear")
            });
        end
    },
    {
        Name = "Buy Equipment",
        Slides = { 12, 13 },
        Look = {
            Slide = 12,
            Place = u241.BasicShop
        },

        Goal = function() -- Line: 1266, Name: Goal
            -- upvalues: u41 (copy)
            if u41.BoughtEquipment() then
                return {
                    Done = true
                };
            end;

            local v271 = u41.EquipmentCost();

            if v271 and u41.Honey() < v271 then
                return u41.Earn("Make Honey for the Shop", v271);
            end;

            local v272 = {
                Text = "Buy something at the Shop",
                WalkTo = u41.ShopTarget("BasicShop"),
                Spot = u41.ShopSpot("BasicShop", "Any")
            };
            local Shops = workspace:FindFirstChild("Shops");

            if Shops then
                Shops = Shops:FindFirstChild("BasicShop");
            end;

            v272.Shop = Shops;

            return v272;
        end
    },
    {
        Name = "Buy a Basic Egg",
        Slides = { 14, 32, 33, 34, 35, 24, 25 },
        Look = {
            Slide = 14,
            Place = u241.EggDispenser
        },

        Goal = function() -- Line: 1276, Name: Goal
            -- upvalues: u41 (copy)
            if u41.BoughtBasicEgg() then
                return {
                    Done = true
                };
            end;

            local v273 = u41.BasicEggCost();
            local v274;

            if v273 and u41.Honey() < v273 then
                v274 = u41.Earn("Make Honey for a Basic Egg", v273);
            else
                v274 = {
                    Text = "Buy a Basic Egg",
                    WalkTo = u41.ShopTarget("EggDispenser"),
                    Spot = u41.ShopSpot("EggDispenser", "Buy")
                };
                local Shops = workspace:FindFirstChild("Shops");

                if Shops then
                    Shops = Shops:FindFirstChild("EggDispenser");
                end;

                v274.Shop = Shops;
            end;

            local v275 = u41.ActiveShop();

            if v275 ~= nil then
                local Shops = workspace:FindFirstChild("Shops");

                if Shops then
                    Shops = Shops:FindFirstChild("EggDispenser");
                end;

                if v275 ~= Shops then
                    v274.Shop = v275;
                    v274.WalkTo = nil;
                    v274.Spot = u41.ActivateSpot("Leave Shop");
                end;
            end;

            return v274;
        end
    },
    {
        Name = "Hatch the new Egg",
        Slides = {},

        Goal = function() -- Line: 1296, Name: Goal
            -- upvalues: hatchGoal (copy)
            return hatchGoal(2, "Hatch your new Egg");
        end
    },
    {
        Name = "Collect your Royal Jelly",
        PagesFirst = true,
        Slides = { "Reward" },
        Look = {
            Slide = "Reward",
            Place = u241.Reward
        },

        Goal = function() -- Line: 961, Name: rewardGoal
            -- upvalues: u41 (copy), u34 (copy)
            if u41.RewardGiven() or (u34.State == "Off" or u34.State == "No") then
                return {
                    Done = true
                };
            end;

            local v276 = {
                Text = "Collect your Royal Jelly"
            };
            local v277 = u41.ActiveShop();

            if v277 ~= nil then
                v276.Shop = v277;
                v276.Spot = u41.ActivateSpot("Leave Shop");

                return v276;
            end;

            local v278 = u41.CamState();

            if v278 == "HiveView" then
                v276.Spot = u41.HiveViewSpot(true);
            elseif v278 == "Default" and u41.Root() then
                local v279;

                if u34.State == "Dropped" and u34.Pos then
                    local v280 = u34.Pos - u41.Root().Position;
                    v279 = Vector3.new(v280.X, 0, v280.Z).Magnitude <= 6;
                else
                    v279 = false;
                end;

                u41.AskReward(v279);
            end;

            if u34.State == "Dropped" and u34.Pos then
                v276.WalkTo = {
                    Hidden = false,
                    Point = u34.Pos
                };
            end;

            return v276;
        end
    },
    {
        Name = "Use the Royal Jelly",
        PagesFirst = true,
        Slides = { 18, "JellyWhat", "JellyHow" },
        Goal = jellyGoal
    },
    {
        Name = "The last pages",
        Slides = { 19, 20, 21, 22, 23, "Monsters", 36 }
    }
};

local function slideNumbered(p282) -- Line: 1319
    -- upvalues: u11 (ref), u10 (ref), u4 (copy), u3 (copy)
    if p282 == "G" then
        return u11 >= 1 and u10[4] or nil;
    end;

    if type(p282) ~= "string" then
        local v283 = u10[p282 + (p282 > 3 and u11 or 0)];

        return v283 and (u3[p282] and u11 < 1) and {
            Title = u3[p282],
            Text = v283.Text,
            Image = v283.Image
        } or v283;
    end;

    local u284 = u4[p282];

    if not u284 then
        return nil;
    end;

    local u285 = nil;
    pcall(function() -- Line: 1328
        -- upvalues: u285 (ref), u284 (copy)
        u285 = require(game.ReplicatedStorage.EggTypes).Get(u284.Item).Icon;
    end);

    return {
        Fit = true,
        Title = u284.Title,
        Text = u284.Text,
        Image = u285
    };
end;

local function pagesOf(p286, p287) -- Line: 1341
    -- upvalues: u259 (copy), u32 (ref), slideNumbered (copy)
    local v288 = {};

    for i, v in ipairs(p286.Slides) do
        if type(v) == "string" and u259[v] then
            if not u32[v] then
                u32[v] = true;

                for _, v2 in ipairs(u259[v].Slides) do
                    local v289 = slideNumbered(v2);

                    if v289 then
                        table.insert(v288, {
                            Title = v289.Title,
                            Text = v289.Text,
                            Image = v289.Image,
                            Slide = v2
                        });
                    end;
                end;
            end;
        else
            local v290 = slideNumbered(v);

            if v290 then
                local v291 = {
                    Title = v290.Title,
                    Text = v290.Text,
                    Image = v290.Image,
                    Fit = v290.Fit,
                    Slide = v
                };
                local v292;

                if p286.Big == nil or i > p286.Big then
                    v292 = false;
                else
                    v292 = not p287;
                end;

                v291.Big = v292;
                table.insert(v288, v291);
            end;
        end;
    end;

    if p287 then
        v288 = #v288 > 1 and { v288[#v288] } or v288;
    end;

    return v288;
end;

local function showPage(p293) -- Line: 1371
    -- upvalues: u22 (ref), u21 (ref), u23 (ref), u24 (ref), u5 (ref)
    local math_max_ret = math.max(1, #u21);
    u22 = math.clamp(p293, 1, math_max_ret);
    u23 = 0;
    u24 = false;
    local v294 = u21[u22];

    if v294 then
        u5.SetPage(v294, u22, #u21);
    end;
end;

local function unfold() -- Line: 1382
    -- upvalues: u29 (ref), u24 (ref), u23 (ref)
    u29 = false;
    u24 = true;
    u23 = 0;
end;

local function turnPage(p295) -- Line: 1388
    -- upvalues: u13 (ref), u14 (ref), u15 (ref), u29 (ref), u24 (ref), u23 (ref), u22 (ref), u21 (ref), u281 (ref), u17 (ref), u1 (copy), u5 (ref)
    if not u13 or (u14 or u15) then
        return;
    end;

    if u29 then
        u29 = false;
        u24 = true;
        u23 = 0;

        return;
    end;

    if p295 > 0 and u22 >= #u21 then
        if u281[u17] and not u281[u17].Goal then
            u1.Finish();
        end;

        return;
    end;

    if p295 < 0 and u22 <= 1 then
        return;
    end;

    local math_max_ret = math.max(1, #u21);
    u22 = math.clamp(u22 + p295, 1, math_max_ret);
    u23 = 0;
    u24 = false;
    local v296 = u21[u22];

    if v296 then
        u5.SetPage(v296, u22, #u21);
    end;

    u24 = true;
end;

local function beginChapter(p297, p298, p299) -- Line: 1412
    -- upvalues: u17 (ref), u25 (ref), u20 (ref), u18 (ref), u19 (ref), u27 (ref), u281 (ref), u21 (ref), u22 (ref), pagesOf (copy), u29 (ref), u23 (ref), u24 (ref), u5 (ref), u30 (ref)
    u17 = p297;
    u25 = 0;
    u20 = nil;
    u18 = nil;
    u19 = nil;
    u27 = {};
    local v300 = u281[p297];
    local v301 = u21[u22];
    u21 = {};
    local v302 = pagesOf(v300, p299);

    for _, v in ipairs(v300.PagesFirst and { v302, p298 or {} } or { p298 or {}, v302 }) do
        for _, v2 in ipairs(v) do
            table.insert(u21, v2);
        end;
    end;

    local u303 = {};

    for _, v in ipairs(u21) do
        if v.Image then
            table.insert(u303, v.Image);
        end;
    end;

    if #u303 > 0 then
        task.spawn(function() -- Line: 1434
            -- upvalues: u303 (copy)
            pcall(function() -- Line: 1435
                -- upvalues: u303 (ref)
                game:GetService("ContentProvider"):PreloadAsync(u303);
            end);
        end);
    end;

    if #u21 > 0 then
        u29 = false;
    elseif v301 and v300.Goal then
        u21 = {
            {
                Title = v301.Title,
                Text = v301.Text,
                Image = v301.Image,
                Fit = v301.Fit,
                Slide = v301.Slide
            }
        };
        u29 = true;
    end;

    local math_max_ret = math.max(1, #u21);
    u22 = math.clamp(1, 1, math_max_ret);
    u23 = 0;
    u24 = false;
    local v304 = u21[u22];

    if v304 then
        u5.SetPage(v304, u22, #u21);
    end;

    u30 = v300.Look;

    if v300.Goal then
        u5.SetGoal(v300.Name, nil, 0, false);

        return;
    end;

    u5.SetGoal(nil);
end;

function u1.Finish() -- Line: 1456
    -- upvalues: u14 (ref), u8 (ref), u7 (ref), u6 (ref)
    if u14 then
        return;
    end;

    u14 = true;
    u8.Stop();
    u7.Remove();
    u6.Clear();
end;

local function isBehind(p305) -- Line: 1465
    -- upvalues: u33 (ref)
    if not p305.Goal then
        return false;
    end;

    u33 = true;
    local success, result = pcall(p305.Goal);
    u33 = false;

    if success then
        if type(result) == "table" then
            success = result.Done == true;
        else
            success = false;
        end;
    end;

    return success;
end;

local function nextChapter() -- Line: 1474
    -- upvalues: u22 (ref), u21 (ref), u17 (ref), u281 (ref), u33 (ref), u16 (ref), pagesOf (copy), u1 (copy), beginChapter (copy)
    local v306 = {};

    for i = u22 + 1, #u21 do
        table.insert(v306, u21[i]);
        local _ = i;
    end;

    local v307 = u17 + 1;

    while u281[v307] do
        local v308 = u281[v307];
        local v309;

        if v308.Goal then
            u33 = true;
            local v310;
            v309, v310 = pcall(v308.Goal);
            u33 = false;

            if v309 then
                if type(v310) == "table" then
                    v309 = v310.Done == true;
                else
                    v309 = false;
                end;
            end;
        else
            v309 = false;
        end;

        if not v309 then
            break;
        end;

        if u16 then
            for _, v in ipairs((pagesOf(u281[v307]))) do
                table.insert(v306, v);
            end;
        end;

        v307 = v307 + 1;
    end;

    if u281[v307] then
        beginChapter(v307, v306);

        return;
    end;

    u1.Finish();
end;

local function check() -- Line: 1498
    -- upvalues: u13 (ref), u14 (ref), u15 (ref), u281 (ref), u17 (ref), u20 (ref), nextChapter (copy), u18 (ref), u5 (ref), u22 (ref), u21 (ref), u23 (ref), u1 (copy), u8 (ref), u259 (copy), u32 (ref), u29 (ref), slideNumbered (copy), u24 (ref), u19 (ref)
    if not u13 or (u14 or u15) then
        return;
    end;

    local v311 = u281[u17];

    if not v311 then
        return;
    end;

    if u20 then
        if u20 >= 1.2 then
            nextChapter();
        end;

        return;
    end;

    if not v311.Goal then
        u18 = {};
        u5.SetForwardLit(true);

        if u22 >= #u21 and u23 >= 15 then
            u1.Finish();
        end;

        return;
    end;

    local v312 = u21[u22];

    if not (v312 and v312.Big or u8.Playing()) then
        for i, v in pairs(u259) do
            if not u32[i] then
                local success, result = pcall(v.When);

                if success and result then
                    u32[i] = true;
                    local v313 = u29 and #u21;

                    if not v313 then
                        local v314 = math.min(u22, #u21) - 1;
                        v313 = math.max(0, v314);
                    end;

                    local v315 = 0;

                    for _, v2 in ipairs(v.Slides) do
                        local v316 = slideNumbered(v2);

                        if v316 then
                            v315 = v315 + 1;
                            table.insert(u21, v313 + v315, {
                                Title = v316.Title,
                                Text = v316.Text,
                                Image = v316.Image,
                                Slide = v2
                            });
                        end;
                    end;

                    if v315 > 0 then
                        local math_max_ret = math.max(1, #u21);
                        u22 = math.clamp(v313 + 1, 1, math_max_ret);
                        u23 = 0;
                        u24 = false;
                        local v317 = u21[u22];

                        if v317 then
                            u5.SetPage(v317, u22, #u21);
                        end;

                        u29 = false;
                    end;
                end;
            end;
        end;
    end;

    local success, result = pcall(v311.Goal);

    if not success then
        warn("GuidedTutorial: the goal of \"" .. v311.Name .. "\" failed: " .. tostring(result));

        return;
    end;

    if result.Done then
        result.Shop = u18 and u18.Shop;
    end;

    u18 = result;

    if result.Done then
        u20 = 0;
        u5.SetGoal(u19 or v311.Name, nil, 1, true);

        return;
    end;

    u19 = result.Text or v311.Name;
    u5.SetGoal(u19, result.Amount, result.Fraction or 0, false);
end;

local function loadingScreenUp() -- Line: 1573
    -- upvalues: LocalPlayer (copy)
    local LoadingScreenGui = LocalPlayer.PlayerGui:FindFirstChild("LoadingScreenGui");

    if LoadingScreenGui then
        LoadingScreenGui = LoadingScreenGui:FindFirstChild("LoadingMessage", true);
    end;

    local v318;

    if LoadingScreenGui == nil then
        v318 = false;
    else
        v318 = LoadingScreenGui:IsA("GuiObject") and LoadingScreenGui.Visible;
    end;

    return v318;
end;

local u319 = false;

local function lookForCover() -- Line: 1582
    -- upvalues: u21 (ref), u22 (ref), u5 (ref), u9 (ref), LocalPlayer (copy)
    local v320 = u21[u22];

    if v320 and v320.Big then
        return false;
    end;

    local v321, v322, v323, v324 = u5.Home();
    local AbsolutePosition = u9.AbsolutePosition;

    for _, v in ipairs({
        { v321 + v323 / 2, v322 + v324 / 2 },
        { v321 + 10, v322 + 10 },
        { v321 + v323 - 10, v322 + 10 },
        { v321 + 10, v322 + v324 - 10 },
        { v321 + v323 - 10, v322 + v324 - 10 }
    }) do
        local success, result = pcall(function() -- Line: 1589
            -- upvalues: LocalPlayer (ref), v (copy), AbsolutePosition (copy)
            return LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(v[1] + AbsolutePosition.X, v[2] + AbsolutePosition.Y);
        end);

        if success then
            for _, v2 in ipairs(result) do
                local v325 = v2;
                local v326 = v325;
                local v327 = v325;
                v325 = v326;
                v327 = v326;

                while v326.Parent and v326.Parent ~= u9 do
                    v326 = v326.Parent;
                end;

                if v326.Parent == u9 and (v326:IsA("GuiObject") and (v326.ZIndex > 24 and v326.Name ~= "CursorLayer")) then
                    local v328;

                    if v325.BackgroundTransparency < 0.95 then
                        v328 = true;
                    else
                        v328 = v325:IsA("ImageLabel") or v325:IsA("ImageButton");

                        if v328 then
                            if v325.Image == "" then
                                v328 = false;
                            else
                                v328 = v325.ImageTransparency < 0.95;
                            end;
                        end;
                    end;

                    if v328 then
                        return true;
                    end;
                end;
            end;
        end;
    end;

    return false;
end;

local function outOfTheWay() -- Line: 1609
    -- upvalues: u9 (ref), u319 (ref), LocalPlayer (copy), u8 (ref), u41 (copy), u18 (ref)
    if not u9.Enabled then
        return true;
    end;

    if u319 then
        return true;
    end;

    local Tutorial = u9:FindFirstChild("Tutorial");

    if Tutorial and Tutorial.Visible then
        return true;
    end;

    local LoadingScreenGui = LocalPlayer.PlayerGui:FindFirstChild("LoadingScreenGui");

    if LoadingScreenGui then
        LoadingScreenGui = LoadingScreenGui:FindFirstChild("LoadingMessage", true);
    end;

    local v329;

    if LoadingScreenGui == nil then
        v329 = false;
    else
        v329 = LoadingScreenGui:IsA("GuiObject") and LoadingScreenGui.Visible;
    end;

    if v329 then
        return true;
    end;

    if u8.Playing() then
        return false;
    end;

    local v330 = u41.CamState();

    if v330 == "Default" or v330 == "HiveView" then
        return false;
    end;

    if v330 ~= "Shop" then
        return true;
    end;

    local v331 = u18;

    if v331 then
        if u18.Shop == nil then
            v331 = false;
        else
            v331 = u41.ActiveShop() == u18.Shop;
        end;
    end;

    return not v331;
end;

local function overlap(p332, p333, p334, p335, p336, p337, p338, p339) -- Line: 1625
    local v340;

    if p332 < p336 + p338 and (p336 < p332 + p334 and p333 < p337 + p339) then
        v340 = p337 < p333 + p335;
    else
        v340 = false;
    end;

    return v340;
end;

local function tryLook(p341, p342, p343) -- Line: 1631
    -- upvalues: u30 (ref), u20 (ref), u18 (ref), u8 (ref), u41 (copy), u9 (ref), showing (copy), LocalPlayer (copy), u31 (ref), u21 (ref), u22 (ref), u23 (ref), u24 (ref), u5 (ref), u29 (ref)
    local v344 = u30;

    if not v344 then
        return;
    end;

    if p341 or (p342 or (p343 or (u20 or (not u18 or u8.Playing())))) then
        return;
    end;

    if u41.CamState() ~= "Default" or u41.Dragging() then
        return;
    end;

    local BeePopUp = u9:FindFirstChild("BeePopUp");

    if BeePopUp and showing(BeePopUp) then
        return;
    end;

    local v345 = u41.Root();
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if not (v345 and (Character and Character.FloorMaterial ~= Enum.Material.Air)) then
        return;
    end;

    local success, result = pcall(v344.Place);

    if not (success and result) then
        return;
    end;

    u30 = nil;

    if u31[result.Key] then
        return;
    end;

    local v346 = result.Look - v345.Position;

    if not result.Always and Vector3.new(v346.X, 0, v346.Z).Magnitude < 60 then
        return;
    end;

    u31[result.Key] = true;

    for i, v in ipairs(u21) do
        if v.Slide == v344.Slide then
            if i ~= u22 then
                local math_max_ret = math.max(1, #u21);
                u22 = math.clamp(i, 1, math_max_ret);
                u23 = 0;
                u24 = false;
                local v347 = u21[u22];

                if v347 then
                    u5.SetPage(v347, u22, #u21);
                end;
            end;

            break;
        end;
    end;

    u29 = false;
    u23 = 0;
    u8.Play(result.Look, result.Size, function() -- Line: 1659
        -- upvalues: u23 (ref)
        u23 = 0;
    end, result.Side, result.View);
end;

local function step(p348) -- Line: 1664
    -- upvalues: u13 (ref), u14 (ref), u15 (ref), outOfTheWay (copy), u21 (ref), u22 (ref), u281 (ref), u17 (ref), u9 (ref), tryLook (copy), u8 (ref), u5 (ref), u6 (ref), u18 (ref), u20 (ref), u26 (ref), showing (copy), u29 (ref), u23 (ref), u24 (ref), u41 (copy), u25 (ref), u7 (ref)
    if not u13 then
        return;
    end;

    local v349 = u14 or (u15 or outOfTheWay());
    local v350 = u21[u22];
    local v351 = u281[u17];
    local v352;

    if v350 == nil then
        v352 = false;
    else
        v352 = v350.Big == true;
    end;

    local QuestionBox = u9:FindFirstChild("QuestionBox");
    local v353;

    if QuestionBox == nil then
        v353 = false;
    else
        v353 = QuestionBox:IsA("GuiObject") and QuestionBox.Visible;
    end;

    tryLook(v349, v352, v353);
    local v354 = u8.Playing();
    local v355 = false;
    local v356 = false;

    if v352 and not v349 then
        local v357, v358, v359, v360 = u5.Rect();

        if v357 then
            u6.Point("Window", v357, v358, v359, v360, {
                Arrow = false,
                Ring = false,
                Padding = 0
            });
            v355 = true;
        end;
    elseif v349 or (v353 or (v354 or not (u18 and (u18.Spot and not u20)))) then
        if u15 and (not u14 and os.clock() < u26) then
            local TutorialButton = u9:FindFirstChild("TutorialButton");

            if TutorialButton and showing(TutorialButton) then
                local v361 = TutorialButton.AbsolutePosition - u9.AbsolutePosition;
                u6.Point("Help", v361.X, v361.Y, TutorialButton.AbsoluteSize.X, TutorialButton.AbsoluteSize.Y, {
                    Dim = false,
                    Padding = 4
                });
                v355 = true;
            end;
        end;
    else
        local v362, v363, v364, v365 = u18.Spot.Get();

        if v362 then
            u6.Point(u18.Spot.Key, v362, v363, v364, v365, u18.Spot);
            v355 = true;
            v356 = true;
        end;
    end;

    if not v355 then
        u6.Clear();
    end;

    local v366;

    if v351 == nil then
        v366 = false;
    else
        v366 = v351.Goal ~= nil;
    end;

    if v366 then
        if not (u29 or (v354 or (u20 or u22 < #u21))) and (u24 and 25 or 9) <= u23 then
            u29 = true;
        end;
    else
        u29 = false;
    end;

    local v367 = v349 and "Hidden" or (v352 and "Big" or ((u29 and not v354 or u41.CamState() == "Shop") and "Slim" or "Card"));

    if v356 and (v367 == "Card" or v367 == "Slim") then
        local v368, v369, v370, v371 = u6.Claim();

        if v368 then
            if v367 == "Card" then
                local v372, v373, v374, v375 = u5.Home("Card");
                local v376;

                if v368 < v372 + v374 and (v372 < v368 + v370 and v369 < v373 + v375) then
                    v376 = v373 < v369 + v371;
                else
                    v376 = false;
                end;

                v367 = v376 and "Slim" or v367;
            end;

            if v367 == "Slim" then
                local v377, v378, v379, v380 = u5.Home("Slim");
                local v381;

                if v368 < v377 + v379 and (v377 < v368 + v370 and v369 < v378 + v380) then
                    v381 = v378 < v369 + v371;
                else
                    v381 = false;
                end;

                v367 = v381 and "Hidden" or v367;
            end;
        end;
    end;

    u5.SetPlace(v367);

    if not v349 then
        u25 = u25 + p348;

        if u20 then
            u20 = u20 + p348;
        end;
    end;

    if not (v367 ~= "Card" and v367 ~= "Big" or v354) then
        u23 = u23 + p348;

        if u22 < #u21 and (u24 and 25 or 9) <= u23 then
            local math_max_ret = math.max(1, #u21);
            u22 = math.clamp(u22 + 1, 1, math_max_ret);
            u23 = 0;
            u24 = false;
            local v382 = u21[u22];

            if v382 then
                u5.SetPage(v382, u22, #u21);
            end;
        end;
    end;

    u5.Step(p348);
    u6.Step(p348);
    local v383;

    if v349 or (v352 or (not u18 or u20)) then
        v383 = nil;
    else
        v383 = u18.WalkTo;
    end;

    if v383 and (v383.Point and not v383.Hidden) then
        u7.SetTarget(v383.Point, v383.Hidden ~= nil);
    else
        u7.SetTarget(nil);
    end;

    u7.Step(p348);
end;

function u1.Exit() -- Line: 1779
    -- upvalues: u13 (ref), u14 (ref), u15 (ref), u8 (ref), u26 (ref)
    if not u13 or (u14 or u15) then
        return;
    end;

    u15 = true;
    u8.Stop();
    u26 = os.clock() + 3;
end;

function u1.Enter() -- Line: 1786
    -- upvalues: u13 (ref), u14 (ref), u15 (ref), u26 (ref)
    if not (u13 and (not u14 and u15)) then
        return;
    end;

    u15 = false;
    u26 = 0;
end;

function u1.HelpPressed() -- Line: 1794
    -- upvalues: u13 (ref), u14 (ref), u15 (ref), u1 (copy)
    if not u13 or u14 then
        return false;
    end;

    if u15 then
        u1.Enter();
    else
        u1.Exit();
    end;

    return true;
end;

function u1.IsActive() -- Line: 1805
    -- upvalues: u13 (ref), u14 (ref)
    return u13 and not u14;
end;

function u1.Init(p384, p385) -- Line: 1815
    -- upvalues: u13 (ref), LocalPlayer (copy), u10 (ref), u11 (ref), u9 (ref), u12 (ref), u5 (ref), u6 (ref), u7 (ref), u8 (ref), u38 (ref), u41 (copy), u281 (ref), u33 (ref), u16 (ref), u37 (ref), u1 (copy), u14 (ref), u15 (ref), u29 (ref), u24 (ref), u23 (ref), u22 (ref), u21 (ref), u17 (ref), beginChapter (copy), u39 (ref), RunService (copy), step (copy), UserInputService (copy), u35 (ref), u319 (ref), lookForCover (copy), check (copy), nextChapter (copy), turnPage (copy), u48 (ref), u241 (copy), u31 (ref), u30 (ref), u18 (ref), u19 (ref), u20 (ref), u34 (copy)
    if u13 then
        return true;
    end;

    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        return false;
    end;

    if not LocalPlayer then
        return false;
    end;

    local v386;

    if p385 then
        v386 = p385.Frames;
    else
        v386 = p385;
    end;

    u10 = v386;

    if type(u10) ~= "table" or #u10 < 36 then
        warn("GuidedTutorial: the slide show has fewer slides than SLIDE_COUNT. The guided tutorial is left off.");

        return false;
    end;

    u11 = math.min(1, #u10 - 36);
    u9 = p384;
    u12 = require(game.ReplicatedStorage.ClientStatCache);
    u5 = require(script.Window);
    u6 = require(script.Spotlight);
    u7 = require(script.WorldArrow);
    u8 = require(script.Cutscene);
    u38 = { p384, p385 };
    local v387 = u41.Stats();

    if not v387 or type(v387.Totals) ~= "table" then
        return false;
    end;

    if (v387.Totals.Honey or 0) >= 250000 then
        return false;
    end;

    local v388 = nil;

    for i = 2, #u281 do
        local v389 = u281[i];
        local v390;

        if v389.Goal and not v389.Soft then
            u33 = true;
            local success, result = pcall(v389.Goal);
            u33 = false;

            if not (success and (type(result) == "table" and result.Done)) then
                v388 = i;
                break;
            end;

            v390 = i;
        else
            v390 = i;
        end;
    end;

    if not v388 then
        return false;
    end;

    u16 = v388 == 2;
    local v391 = require(game.ReplicatedStorage.ScreenInfo).GetTileScale() or 1;

    if not u37 then
        u6.Init(p384, 23, v391);
        u5.Init(p384, 24, v391, {
            Close = u1.Exit,

            Forward = function() -- Line: 1871, Name: Forward
                -- upvalues: u13 (ref), u14 (ref), u15 (ref), u29 (ref), u24 (ref), u23 (ref), u22 (ref), u21 (ref), u281 (ref), u17 (ref), u1 (ref), u5 (ref)
                if u13 and not u14 then
                    if u15 then
                        return;
                    end;

                    if u29 then
                        u29 = false;
                        u24 = true;
                        u23 = 0;

                        return;
                    end;

                    if u22 >= #u21 then
                        if u281[u17] and not u281[u17].Goal then
                            u1.Finish();
                        end;
                    else
                        local math_max_ret = math.max(1, #u21);
                        u22 = math.clamp(u22 + 1, 1, math_max_ret);
                        u23 = 0;
                        u24 = false;
                        local v392 = u21[u22];

                        if v392 then
                            u5.SetPage(v392, u22, #u21);
                        end;

                        u24 = true;
                    end;
                end;
            end,

            Back = function() -- Line: 1872, Name: Back
                -- upvalues: u13 (ref), u14 (ref), u15 (ref), u29 (ref), u24 (ref), u23 (ref), u22 (ref), u21 (ref), u5 (ref)
                if u13 and not u14 then
                    if u15 then
                        return;
                    end;

                    if u29 then
                        u29 = false;
                        u24 = true;
                        u23 = 0;

                        return;
                    end;

                    if u22 <= 1 then
                        return;
                    end;

                    local math_max_ret = math.max(1, #u21);
                    u22 = math.clamp(u22 + -1, 1, math_max_ret);
                    u23 = 0;
                    u24 = false;
                    local v393 = u21[u22];

                    if v393 then
                        u5.SetPage(v393, u22, #u21);
                    end;

                    u24 = true;
                end;
            end,

            Open = function() -- Line: 1873, Name: Open
                -- upvalues: u13 (ref), u14 (ref), u15 (ref), u29 (ref), u24 (ref), u23 (ref)
                if u13 and not (u14 or (u15 or not u29)) then
                    u29 = false;
                    u24 = true;
                    u23 = 0;
                end;
            end
        });
    end;

    u13 = true;

    if u41.Hive() then
        beginChapter(v388);
    else
        beginChapter(1, nil, not u16);
    end;

    if u37 then
        if u39 then
            u39();
        end;

        return true;
    end;

    u37 = true;
    RunService.RenderStepped:Connect(step);

    local function isPress(p394) -- Line: 1898
        return p394.UserInputType == Enum.UserInputType.MouseButton1 and true or p394.UserInputType == Enum.UserInputType.Touch;
    end;

    UserInputService.InputBegan:Connect(function(p395) -- Line: 1901
        -- upvalues: u14 (ref), u15 (ref), u41 (ref), u35 (ref)
        if (p395.UserInputType == Enum.UserInputType.MouseButton1 and true or p395.UserInputType == Enum.UserInputType.Touch) and not (u14 or (u15 or (not u41.MenuOpen("Eggs") or p395.Position.X > u41.MenuEdge()))) then
            u35 = os.clock();
        end;
    end);
    UserInputService.InputEnded:Connect(function(p396) -- Line: 1906
        -- upvalues: u35 (ref)
        if p396.UserInputType == Enum.UserInputType.MouseButton1 and true or p396.UserInputType == Enum.UserInputType.Touch then
            u35 = nil;
        end;
    end);
    local u397 = false;

    u39 = function() -- Line: 1913, Name: keepChecking
        -- upvalues: u397 (ref), u13 (ref), u14 (ref), u319 (ref), lookForCover (ref), u41 (ref), u7 (ref), check (ref)
        if u397 then
            return;
        end;

        u397 = true;
        task.spawn(function() -- Line: 1916
            -- upvalues: u13 (ref), u14 (ref), u319 (ref), lookForCover (ref), u41 (ref), u7 (ref), check (ref), u397 (ref)
            while u13 and not u14 do
                u319 = lookForCover();
                local v398 = u41.HiveTarget();
                u7.SetAnchor(v398 and v398.Point + Vector3.new(0, 3, 0) or nil);
                check();
                task.wait(0.2);
            end;

            u397 = false;
        end);
    end;

    if not u397 then
        u397 = true;
        task.spawn(function() -- Line: 1916
            -- upvalues: u13 (ref), u14 (ref), u319 (ref), lookForCover (ref), u41 (ref), u7 (ref), check (ref), u397 (ref)
            while u13 and not u14 do
                u319 = lookForCover();
                local v399 = u41.HiveTarget();
                u7.SetAnchor(v399 and v399.Point + Vector3.new(0, 3, 0) or nil);
                check();
                task.wait(0.2);
            end;

            u397 = false;
        end);
    end;

    if RunService:IsStudio() then
        local BindableFunction = Instance.new("BindableFunction");
        BindableFunction.Name = "GuidedTutorialTest";

        function BindableFunction.OnInvoke(p400, p401) -- Line: 1941
            -- upvalues: u281 (ref), u14 (ref), u15 (ref), beginChapter (ref), u397 (ref), u13 (ref), u319 (ref), lookForCover (ref), u41 (ref), u7 (ref), check (ref), nextChapter (ref), turnPage (ref), u48 (ref), u1 (ref), u241 (ref), u31 (ref), u30 (ref), u29 (ref), u24 (ref), u23 (ref), u5 (ref), u17 (ref), u21 (ref), u22 (ref), u18 (ref), u19 (ref), u20 (ref), u6 (ref), u16 (ref), u34 (ref), u8 (ref)
            if p400 == "Goto" and u281[p401] then
                u14 = false;
                u15 = false;
                beginChapter(p401);

                if not u397 then
                    u397 = true;
                    task.spawn(function() -- Line: 1916
                        -- upvalues: u13 (ref), u14 (ref), u319 (ref), lookForCover (ref), u41 (ref), u7 (ref), check (ref), u397 (ref)
                        while u13 and not u14 do
                            u319 = lookForCover();
                            local v402 = u41.HiveTarget();
                            u7.SetAnchor(v402 and v402.Point + Vector3.new(0, 3, 0) or nil);
                            check();
                            task.wait(0.2);
                        end;

                        u397 = false;
                    end);
                end;
            elseif p400 == "Next" then
                nextChapter();
            elseif p400 == "Page" then
                turnPage(p401 or 1);
            elseif p400 == "Honey" then
                u48 = p401;
            elseif p400 == "Exit" then
                u1.Exit();
            elseif p400 == "Enter" then
                u1.Enter();
            else
                if p400 == "Help" then
                    return u1.HelpPressed();
                end;

                if p400 == "Ask" and u41[p401] then
                    return u41[p401]();
                end;

                if p400 == "Look" and u241[p401] then
                    local success, result = pcall(u241[p401]);

                    if success and result then
                        u31[result.Key] = nil;
                    end;

                    u30 = {
                        Place = u241[p401]
                    };
                elseif p400 == "Unfold" then
                    u29 = false;
                    u24 = true;
                    u23 = 0;
                elseif p400 == "Window" then
                    local v403, v404, v405, v406 = u5.Rect();

                    return v403 and string.format("%d,%d %dx%d", v403, v404, v405, v406) or "not showing";
                end;
            end;

            local v407 = u281[u17];
            local v408 = u21[u22];
            local v409 = u18 and u18.WalkTo;
            local string_format = string.format;
            local v410 = v407 and v407.Name or "-";
            local v411 = v408 and v408.Text:sub(1, 28) or "-";
            local v412 = tostring(u19);
            local v413 = tostring(u18 and u18.Amount);

            return string_format("step %d \"%s\" | page %d/%d \"%s\" | goal \"%s\" %s %s | done %s | lit %s | walk %s | finished %s exited %s fromTheStart %s | hatched %d honey %d pollen %d/%d madeHoney %s bear %s egg %s gear %s | eggCost %s gearCost %s | cam %s | arrow %s | covered %s | folded %s | quest %s | reward %s | look owed %s playing %s", u17, v410, u22, #u21, v411, v412, v413, tostring(u18 and u18.Fraction), tostring(u20), tostring(u6.Pointing()), v409 and tostring(v409.Point) .. " hidden " .. tostring(v409.Hidden) or "-", tostring(u14), tostring(u15), tostring(u16), u41.Hatched(), u41.Honey(), u41.Pollen(), u41.Capacity(), tostring(u41.MadeHoney()), tostring(u41.MetBlackBear()), tostring(u41.BoughtBasicEgg()), tostring(u41.BoughtEquipment()), tostring(u41.BasicEggCost()), tostring(u41.EquipmentCost()), u41.CamState(), u7.Describe(), tostring(u319), tostring(u29), tostring(u41.FirstQuest()), tostring(u34.State), tostring(u30 ~= nil), (tostring(u8.Playing())));
        end;

        BindableFunction.Parent = p384;
    end;

    return true;
end;

u1.Demo = {};

local function demoAllowed() -- Line: 2001
    -- upvalues: RunService (copy), u38 (ref)
    local v414 = RunService:IsStudio() and u38 ~= nil;

    return v414;
end;

function u1.Demo.StartOver() -- Line: 2005
    -- upvalues: RunService (copy), u38 (ref), u37 (ref), u8 (ref), u7 (ref), u6 (ref), u40 (ref), u13 (ref), u14 (ref), u15 (ref), u16 (ref), u17 (ref), u18 (ref), u19 (ref), u20 (ref), u21 (ref), u22 (ref), u23 (ref), u24 (ref), u25 (ref), u26 (ref), u27 (ref), u28 (ref), u29 (ref), u30 (ref), u31 (ref), u32 (ref), u33 (ref), u34 (copy), u35 (ref), u48 (ref), u36 (ref), u1 (copy)
    local v415 = RunService:IsStudio() and u38 ~= nil;

    if not v415 then
        return false;
    end;

    if u37 then
        u8.Stop();
        u7.Remove();
        u6.Clear();
    end;

    u40 = u40 + 1;
    u13 = false;
    u14 = false;
    u15 = false;
    u16 = false;
    u17 = 0;
    u18 = nil;
    u19 = nil;
    u20 = nil;
    u21 = {};
    u22 = 1;
    u23 = 0;
    u24 = false;
    u25 = 0;
    u26 = 0;
    u27 = {};
    u28 = {};
    u29 = false;
    u30 = nil;
    u31 = {};
    u32 = {};
    u33 = false;
    u34.State = nil;
    u34.Pos = nil;
    u34.AskedAt = 0;
    u34.Asking = false;
    u35 = nil;
    u48 = nil;
    u36 = false;

    return u1.Init(u38[1], u38[2]) == true;
end;

function u1.Demo.Stop() -- Line: 2023
    -- upvalues: RunService (copy), u38 (ref), u13 (ref), u1 (copy), u14 (ref), u36 (ref), u40 (ref)
    local v416 = RunService:IsStudio() and u38 ~= nil;

    if not (v416 and u13) then
        return;
    end;

    u1.Finish();
    u14 = true;
    u36 = false;
    u40 = u40 + 1;
    local u417 = u40;
    task.delay(1, function() -- Line: 2031
        -- upvalues: u417 (copy), u40 (ref), u13 (ref)
        if u417 == u40 then
            u13 = false;
        end;
    end);
end;

function u1.Demo.Peek() -- Line: 2036
    -- upvalues: RunService (copy), u13 (ref), u14 (ref), u15 (ref), u17 (ref), u281 (ref), u21 (ref), u22 (ref), u19 (ref), u18 (ref), u20 (ref), u29 (ref), u8 (ref), u30 (ref), u7 (ref), u41 (copy), u34 (copy)
    if not RunService:IsStudio() then
        return nil;
    end;

    local v418 = {
        Started = u13,
        Finished = u14,
        Exited = u15,
        Step = u17,
        Steps = u281 and #u281 or 0
    };

    if not u13 then
        return v418;
    end;

    local v419 = u281[u17];
    local v420 = u21[u22];
    local v421;

    if v419 then
        v421 = v419.Name;
    else
        v421 = v419;
    end;

    v418.Name = v421;
    local v422;

    if v419 == nil then
        v422 = false;
    else
        v422 = v419.Goal ~= nil;
    end;

    v418.HasGoal = v422;
    v418.Goal = u19;
    v418.Amount = u18 and u18.Amount;
    v418.Done = u20 ~= nil;
    v418.Page = u22;
    v418.Pages = #u21;
    local v423;

    if v420 then
        v423 = tostring(v420);
    else
        v423 = v420;
    end;

    v418.PageId = v423;
    local v424;

    if v420 then
        v424 = v420.Title;
    else
        v424 = v420;
    end;

    v418.PageTitle = v424;
    local v425;

    if v420 == nil then
        v425 = false;
    else
        v425 = v420.Big == true;
    end;

    v418.Big = v425;
    v418.Folded = u29;
    v418.Looking = u8.Playing();
    v418.LookOwed = u30 ~= nil;
    local v426 = u18 and u18.Spot;

    if v426 then
        v418.Spot = v426.Key;
        local v427, v428, v429, v430 = v426.Get();

        if v427 then
            v418.SpotRect = {
                v427,
                v428,
                v429,
                v430
            };
        end;
    end;

    local v431 = u18 and u18.WalkTo;

    if v431 and v431.Point then
        local v432 = v431.Hidden == true;
        v418.WalkTo = v431.Point;
        v418.WalkHidden = v432;
    end;

    v418.Route = u7.Route();
    v418.Shop = u18 and u18.Shop;
    local v433 = u41.Honey();
    local v434 = u41.Pollen();
    local v435 = u41.Capacity();
    v418.Honey = v433;
    v418.Pollen = v434;
    v418.Capacity = v435;
    v418.InField = u41.InField();
    local v436 = u41.HiveTarget();

    if v436 then
        v436 = v436.Point;
    end;

    v418.Hive = v436;
    v418.Reward = u34.State;

    return v418;
end;

function u1.Demo.TurnPage(p437) -- Line: 2075
    -- upvalues: RunService (copy), u38 (ref), turnPage (copy), u24 (ref)
    local v438 = RunService:IsStudio() and u38 ~= nil;

    if not v438 then
        return;
    end;

    turnPage(p437 or 1);
    u24 = false;
end;

function u1.Demo.Drag(p439) -- Line: 2083
    -- upvalues: RunService (copy), u38 (ref), u36 (ref)
    local v440 = RunService:IsStudio() and u38 ~= nil;

    if not v440 then
        return;
    end;

    u36 = p439 == true;
end;

return u1;