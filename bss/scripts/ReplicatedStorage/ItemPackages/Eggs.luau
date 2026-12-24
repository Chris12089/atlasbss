-- Decompiled with Potassium's decompiler.

local u1 = {};
local EggTypes = require(game.ReplicatedStorage.EggTypes);
local Events = require(game.ReplicatedStorage.Events);
local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
local u2 = require(game.ReplicatedStorage.Utils.KeyCompressor).New({
    Category = "C",
    Amount = "A",
    Type = "T",
    SilenceSource = "I",
    VisibleSource = "V",
    Source = "S",
    Mute = "M",
    BufferMsg = "B",
    Alert = "R",
    Logged = "L",
    TreasureID = "D",
    IgnoreCap = "G",
    OpenMenu = "o",
    AlertColor = "K"
});

local function updateEggTypeGuis(p3) -- Line: 39
    require(game.ReplicatedStorage.Gui.EggMenu).UpdateEggType(p3);
    require(game.ReplicatedStorage.Gui.PlayerActivesGui).UpdateEggTypeCount(p3);
end;

function u1.Exists(p4) -- Line: 50
    -- upvalues: EggTypes (copy)
    local Amount = p4.Amount;

    if Amount == nil or Amount < 1 then
        return false;
    end;

    return EggTypes.Exists(p4.Type);
end;

function u1.PlayerHas(p5, p6) -- Line: 58
    local Amount = p5.Amount;

    if Amount == nil then
        return false;
    end;

    local Type = p5.Type;

    if Type == nil then
        return false;
    end;

    local v7 = p6.Eggs[Type];

    return Amount <= (v7 == nil and 0 or v7);
end;

function u1.CountAmountPlayerHas(p8, p9) -- Line: 68
    if p8.Amount == nil then
        return 0;
    end;

    local Type = p8.Type;

    return Type == nil and 0 or (p9.Eggs[Type] or 0);
end;

function u1.Title(p10, p11) -- Line: 78
    -- upvalues: u1 (copy), EggTypes (copy), NumberCommas (copy)
    if not u1.Exists(p10) then
        return nil;
    end;

    local v12 = EggTypes.Get(p10.Type);
    local Amount = p10.Amount;

    if p11 or Amount == 1 then
        return v12.Title or v12.DisplayName;
    end;

    if v12.Title then
        return NumberCommas(Amount) .. " " .. v12.Title .. "s";
    end;

    return NumberCommas(Amount) .. " " .. v12.PluralDisplayName;
end;

function u1.CheckRequirements(p13, p14) -- Line: 103
    -- upvalues: EggTypes (copy)
    local v15 = EggTypes.Get(p13.Type);

    if v15 then
        return not v15.PurchaseRequirements and true or (require(game.ReplicatedStorage.StatTools).CheckReqs(p14, v15.PurchaseRequirements) and true or false);
    end;

    return false;
end;

function u1.PurchaseRequirements(p16, p17) -- Line: 130
    -- upvalues: u1 (copy), EggTypes (copy)
    if not u1.Exists(p16) then
        return nil;
    end;

    local v18 = EggTypes.Get(p16.Type);

    if v18 then
        return v18.PurchaseRequirements;
    end;

    return nil;
end;

function u1.NumericDescription(p19) -- Line: 144
    -- upvalues: u1 (copy), EggTypes (copy)
    if not u1.Exists(p19) then
        return nil;
    end;

    local v20 = EggTypes.Get(p19.Type);
    local Amount = p19.Amount;

    if not Amount then
        return nil;
    end;

    if Amount == 1 then
        return "1 " .. v20.DisplayName;
    end;

    return Amount .. " " .. v20.PluralDisplayName;
end;

function u1.Description(p21) -- Line: 161
    -- upvalues: u1 (copy), EggTypes (copy)
    if not u1.Exists(p21) then
        return nil;
    end;

    local Type = EggTypes:GetType(p21.Type);

    if p21.Promo and Type.PromoDescription then
        return Type.PromoDescription;
    end;

    return Type.Description;
end;

function u1.CanGive(p22, p23) -- Line: 177
    -- upvalues: u1 (copy), EggTypes (copy)
    if not p23 then
        print("cant give pack cause no stats");

        return false;
    end;

    if not u1.Exists(p22) then
        warn("cant give pack cause either type " .. tostring(p22.Type) .. " doesn\'t exist or amount " .. tostring(p22.Amount) .. " is invalid, category: ", p22.Category, p22, debug.traceback());

        return false;
    end;

    if p22.TreasureID ~= nil then
        local Treasures = p23.Treasures;

        if not Treasures then
            Treasures = {};
            p23.Treasures = Treasures;
        end;

        for _, v in ipairs(Treasures) do
            if v == p22.TreasureID then
                return false;
            end;
        end;
    end;

    local v24 = EggTypes.Get(p22.Type);

    if v24.Unique then
        local v25 = p23.Eggs[p22.Type];

        if v25 ~= nil and v25 > 0 then
            return false;
        end;
    end;

    if v24.BeeType then
        local v26 = require(game.ReplicatedStorage.BeeTypes):Get(v24.BeeType);

        if v26 and v26.Unique then
            local v27 = require(game.ReplicatedStorage.StatTools).DiscoveredBeeCount(p23, nil, nil, v24.BeeType);

            if v27 ~= nil and v27 > 0 then
                return false;
            end;
        end;
    end;

    return true;
end;

function u1.Icon(p28) -- Line: 253
    -- upvalues: u1 (copy), EggTypes (copy)
    if u1.Exists(p28) then
        return EggTypes.Get(p28.Type).Icon;
    end;

    return nil;
end;

local u29 = {
    Treat = true,
    RoyalJelly = true
};

function u1.CanPurchase(p30, p31, p32) -- Line: 273
    -- upvalues: EggTypes (copy), u1 (copy), u29 (copy)
    local Type = p30.Type;
    local Type2 = EggTypes:GetType(Type);

    if not Type2 then
        return false, "Invalid Type";
    end;

    if not u1.CheckRequirements(p30, p31, p32) then
        return false;
    end;

    if Type == "Basic" then
        return (p30.Amount or 1) < 11000000;
    end;

    if u29[Type] then
        return (p31.Eggs[Type] or 0) + (p30.Amount or 1) <= 50000000000000, "Max Owned";
    end;

    if p30.IgnoreCap or not Type2.Capacity then
        return true;
    end;

    return (p31.Eggs[p30.Type] or 0) + (p30.Amount or 1) <= Type2.Capacity, "Capacity Exceeded";
end;

local function basicEggCost(p33, p34) -- Line: 306
    local v35 = p34 == nil and 1 or p34;

    if v35 > 1000 then
        return {
            Category = "Honey",
            Amount = (1 / 0)
        };
    end;

    local function price(p36) -- Line: 316
        local v37 = 0;
        local v38 = 1000;

        while v37 < p36 - 1 do
            v38 = v38 + v38 * 0.5 + 1000 / (v37 + 1);
            v37 = v37 + 1;
        end;

        return v38 > 10000000 and 10000000 or v38;
    end;

    local v39 = 0;

    for i = p33, p33 + v35 - 1 do
        local v40 = 0;
        local v41 = 1000;

        while v40 < i - 1 do
            v41 = v41 + v41 * 0.5 + 1000 / (v40 + 1);
            v40 = v40 + 1;
        end;

        v39 = v39 + (v41 > 10000000 and 10000000 or v41);
    end;

    return {
        Category = "Honey",
        Amount = math.floor(v39 + 0.5)
    };
end;

local function royalJellyCost(p42) -- Line: 360
    local v43 = 250000 + 10000 * (p42 - 1);

    return v43 > 1000000 and 1000000 or v43;
end;

local function multipleRoyalJellyCost(p44, p45) -- Line: 376
    local v46 = 0;
    local v47 = 0;

    while v46 < p45 do
        local v48 = 250000 + 10000 * (1 + p44 + v46 - 1);
        local v49 = v48 > 1000000 and 1000000 or v48;
        v47 = v47 + v49;
        v46 = v46 + 1;

        if v49 >= 1000000 then
            break;
        end;
    end;

    if v46 < p45 then
        v47 = v47 + (p45 - v46) * 1000000;
    end;

    return v47;
end;

local function treatCost(p50) -- Line: 401
    local v51 = 100 + 100 * (p50 - 1);

    return v51 > 10000 and 10000 or v51;
end;

local function multipleTreatCost(p52, p53) -- Line: 416
    local v54 = 0;
    local v55 = 0;

    while v54 < p53 do
        local v56 = 100 + 100 * (1 + p52 + v54 - 1);
        local v57 = v56 > 10000 and 10000 or v56;
        v55 = v55 + v57;
        v54 = v54 + 1;

        if v57 >= 10000 then
            break;
        end;
    end;

    if v54 < p53 then
        v55 = v55 + (p53 - v54) * 10000;
    end;

    return v55;
end;

local function ticketCost(p58) -- Line: 441
    if p58 > 50000 then
        local math_pow_ret = math.pow(p58 - 50000, 1.85);

        return math.floor(math_pow_ret) * 10000000 + 100000000000;
    end;

    local math_pow_ret = math.pow(p58 - 1, p58 < 500 and 1.2 or 1.7);

    return math.floor(math_pow_ret) * 1000 + 100000;
end;

local BeequipMenus = require(game.ReplicatedStorage.Gui.BeequipMenus);
local START_STORAGE_SLOTS = BeequipMenus.START_STORAGE_SLOTS;
local STORAGE_SLOT_UPGRADE_INTERVAL = BeequipMenus.STORAGE_SLOT_UPGRADE_INTERVAL;
local math_ceil_ret = math.ceil((BeequipMenus.MAX_STORAGE_SLOTS - START_STORAGE_SLOTS) / STORAGE_SLOT_UPGRADE_INTERVAL);

local function beequipStorageSlotIntervalCost(p59) -- Line: 494
    -- upvalues: math_ceil_ret (copy), STORAGE_SLOT_UPGRADE_INTERVAL (copy)
    if math_ceil_ret < p59 then
        print("exceeded upgrade cost intervals");

        return nil;
    end;

    local v60 = (math.pow(p59 * STORAGE_SLOT_UPGRADE_INTERVAL, 2.2) + 100) / 50;
    local v61 = math.floor(v60) * 50 + 0.5;

    return math.floor(v61);
end;

local function beequipStorageSlotCost(p62) -- Line: 511
    -- upvalues: START_STORAGE_SLOTS (copy), STORAGE_SLOT_UPGRADE_INTERVAL (copy), math_ceil_ret (copy)
    local math_ceil_ret2 = math.ceil((p62 - START_STORAGE_SLOTS) / STORAGE_SLOT_UPGRADE_INTERVAL);
    local v63;

    if math_ceil_ret < math_ceil_ret2 then
        print("exceeded upgrade cost intervals");
        v63 = nil;
    else
        local v64 = (math.pow(math_ceil_ret2 * STORAGE_SLOT_UPGRADE_INTERVAL, 2.2) + 100) / 50;
        local v65 = math.floor(v64) * 50 + 0.5;
        v63 = math.floor(v65);
    end;

    if v63 then
        return v63 / STORAGE_SLOT_UPGRADE_INTERVAL;
    end;

    print("nil inervCost");

    return nil;
end;

local function slotSwapperCost(p66, p67) -- Line: 660
    local v68 = 0;

    for i = 0, p67 - 1 do
        v68 = v68 + math.min(100, 5 + (p66 + i) * 5);
        local _ = i;
    end;

    return v68;
end;

function u1.GetCost(p69, p70) -- Line: 668
    -- upvalues: u1 (copy), EggTypes (copy), basicEggCost (copy), multipleRoyalJellyCost (copy), multipleTreatCost (copy), START_STORAGE_SLOTS (copy), STORAGE_SLOT_UPGRADE_INTERVAL (copy), math_ceil_ret (copy)
    if not u1.Exists(p69) then
        return nil;
    end;

    local Type = p69.Type;
    local v71 = p70.Totals.Purchases.Eggs[Type] or 0;
    local math_floor_ret = math.floor((p69.Amount or 1) + 0.5);

    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        return nil;
    end;

    local v72 = EggTypes.Get(Type);

    if not v72 then
        return nil;
    end;

    if v72.PurchaseLimit and v71 + math_floor_ret > v72.PurchaseLimit then
        return nil;
    end;

    if v72.Ingredients then
        return require(game.ReplicatedStorage.DeepCopy)(v72.Ingredients);
    end;

    if Type == "Basic" then
        return basicEggCost(1 + v71, math_floor_ret);
    end;

    if Type == "RoyalJelly" then
        return {
            Category = "Honey",
            Amount = multipleRoyalJellyCost(v71, math_floor_ret)
        };
    end;

    if Type == "Treat" then
        return {
            Category = "Honey",
            Amount = multipleTreatCost(v71, math_floor_ret)
        };
    end;

    if Type == "Eviction" then
        return {
            Category = "Honey",
            Amount = 50000 * math_floor_ret
        };
    end;

    if Type == "Gumdrops" then
        local v73 = math.floor(p69.Amount + 0.5) / 3;

        return {
            Category = "Eggs",
            Type = "Ticket",
            Amount = math.ceil(v73)
        };
    end;

    if Type == "Ticket" then
        local v74 = 0;
        local v75 = 0;

        while v74 < math_floor_ret do
            local v76 = 1 + v71 + v74;
            local v77;

            if v76 > 50000 then
                local math_pow_ret = math.pow(v76 - 50000, 1.85);
                v77 = math.floor(math_pow_ret) * 10000000 + 100000000000;
            else
                local math_pow_ret = math.pow(v76 - 1, v76 < 500 and 1.2 or 1.7);
                v77 = math.floor(math_pow_ret) * 1000 + 100000;
            end;

            v75 = v75 + v77;
            v74 = v74 + 1;
        end;

        return {
            Category = "Honey",
            Amount = v75
        };
    end;

    if Type == "Slot-Swapper" then
        local v78 = math_floor_ret < 1 and 1 or math_floor_ret;

        if v78 > 1000 then
            return nil;
        end;

        local v79 = 0;
        local v80 = {
            Category = "Eggs",
            Type = "Ticket"
        };

        for i = 0, v78 - 1 do
            v79 = v79 + math.min(100, 5 + (v71 + i) * 5);
            local _ = i;
        end;

        v80.Amount = v79;

        return v80;
    end;

    if Type == "BeequipStorageSlot" then
        local v81 = p70.Beequips.StorageSize or START_STORAGE_SLOTS;
        local v82 = 0;

        for i = 1, math_floor_ret do
            local math_ceil_ret2 = math.ceil((v81 + i - START_STORAGE_SLOTS) / STORAGE_SLOT_UPGRADE_INTERVAL);
            local v83;

            if math_ceil_ret < math_ceil_ret2 then
                print("exceeded upgrade cost intervals");
                v83 = nil;
            else
                local v84 = (math.pow(math_ceil_ret2 * STORAGE_SLOT_UPGRADE_INTERVAL, 2.2) + 100) / 50;
                local v85 = math.floor(v84) * 50 + 0.5;
                v83 = math.floor(v85);
            end;

            local v86;

            if v83 then
                v86 = v83 / STORAGE_SLOT_UPGRADE_INTERVAL;
            else
                print("nil inervCost");
                v86 = nil;
            end;

            if not v86 then
                print("exceeded storage slots");

                return nil;
            end;

            v82 = v82 + v86;
            local _ = i;
        end;

        return {
            Category = "Eggs",
            Type = "Ticket",
            Amount = math.floor(v82 + 0.5)
        };
    end;

    local v87 = EggTypes.Get(Type);
    local v88 = require(game.ReplicatedStorage.OsTime)();

    if v87.PurchaseDeadline and v87.PurchaseDeadline < v88 then
        return nil;
    end;

    if not v87.TicketCost then
        return v87.HoneyCost and {
            Category = "Honey",
            Amount = math.floor(p69.Amount + 0.5) * v87.HoneyCost
        } or nil;
    end;

    local v89 = math_floor_ret * v87.TicketCost;
    local v90 = {
        Category = "Eggs",
        Type = "Ticket",
        Amount = v89
    };

    if v87.Sale and v88 < v87.Sale.Expiration then
        v90.Amount = math.floor(v89 * (1 - v87.Sale.Discount) + 0.5);
        v90.Discount = v87.Sale.Discount;
    end;

    return v90;
end;

function u1.PurchaseEffect(p91, p92, p93) -- Line: 819
    -- upvalues: u1 (copy)
    if not u1.Exists(p91) then
        return false;
    end;

    local v94 = p92.Totals.Purchases.Eggs[p91.Type];
    p92.Totals.Purchases.Eggs[p91.Type] = (v94 == nil and 0 or v94) + p91.Amount;

    return true;
end;

function u1.Give(p95, p96, p97) -- Line: 844
    -- upvalues: u2 (copy), u1 (copy), EggTypes (copy), Events (copy), AlertBoxes (copy)
    if not p97 then
        p95 = u2:Uncompress(p95);
    end;

    if not u1.Exists(p95) then
        return false;
    end;

    if not p96 then
        return false;
    end;

    local v98 = p96.Eggs[p95.Type];
    local v99 = v98 == nil and 0 or v98;
    local math_floor_ret = math.floor(p95.Amount + 0.5);
    local v100 = EggTypes.Get(p95.Type);
    local v101 = v99 + math_floor_ret;

    if v100.Capacity and (not p95.IgnoreCap and v100.Capacity < v101) then
        v101 = math.max(v99, v100.Capacity);
    end;

    p96.Eggs[p95.Type] = v101;

    if v100.OnGive then
        v100.OnGive(p96, math_floor_ret, p97);
    end;

    p96.Totals.EggsReceived[p95.Type] = (p96.Totals.EggsReceived[p95.Type] or 0) + math_floor_ret;

    if p95.Source then
        local v102;

        if type(p95.Source) == "table" then
            v102 = p95.Source;
        else
            v102 = { p95.Source };
        end;

        for _, v in ipairs(v102) do
            local EggsBySource = p96.Totals.EggsBySource;
            local v103 = EggsBySource[p95.Type];

            if not v103 then
                v103 = {};
                EggsBySource[p95.Type] = v103;
            end;

            v103[v] = (v103[v] or 0) + math_floor_ret;
        end;
    end;

    if p95.TreasureID then
        table.insert(p96.Treasures, p95.TreasureID);
    end;

    if not p95.Mute then
        if p97 then
            local v104 = u2:Compress(p95);
            Events.ServerCall("ServerItemPackEvent", p97, "Give", v104);

            if p95.Type == "SysHoney" then
                local v105 = {
                    Category = "Honey",
                    Amount = p95.Amount,
                    Source = p95.Source
                };
                require(game.ReplicatedStorage.ItemPackages).Give(v105, p96, p97);
            end;
        elseif not v100.Hidden then
            if p95.OpenMenu then
                require(game.ReplicatedStorage.Gui.EggMenu).Open();
            end;

            if p95.TreasureID then
                local v106;

                if p95.Amount and (p95.Amount ~= 1 or v100.PluralDisplayName == v100.DisplayName) then
                    v106 = "You found " .. u1.Title(p95) .. "!";
                else
                    v106 = "You found a " .. u1.Title(p95) .. "!";
                end;

                AlertBoxes:Push(v106, nil, nil, true, false);
            else
                local v107 = p95.Logged == nil and true or p95.Logged == true;
                local v108 = p95.VisibleSource or p95.Source;

                if v108 and type(v108) == "table" then
                    v108 = v108[1];
                end;

                if p95.BufferMsg then
                    AlertBoxes:PushBufferedQuantity(v100.DisplayName, p95.Amount, v108, v107, v100.PluralDisplayName);
                else
                    local v109;

                    if p95.Amount == 1 then
                        v109 = "+1 " .. u1.Title(p95);
                    else
                        v109 = "+" .. u1.Title(p95);
                    end;

                    if v108 and not p95.SilenceSource then
                        v109 = v109 .. " (from " .. v108 .. ")";
                    end;

                    AlertBoxes:Push(v109, nil, p95.AlertColor, not v107, false);
                end;
            end;
        end;
    end;

    if not p97 then
        local Type = p95.Type;
        require(game.ReplicatedStorage.Gui.EggMenu).UpdateEggType(Type);
        require(game.ReplicatedStorage.Gui.PlayerActivesGui).UpdateEggTypeCount(Type);
        require(game.ReplicatedStorage.Gui.EggMenu).Resize();
    end;

    return true;
end;

function u1.Take(p110, p111, p112) -- Line: 1129
    -- upvalues: u1 (copy), EggTypes (copy), Events (copy), AlertBoxes (copy)
    if not u1.PlayerHas(p110, p111) then
        return false;
    end;

    if not p111.Eggs[p110.Type] then
        p111.Eggs[p110.Type] = 0;
    end;

    local v113 = p111.Eggs[p110.Type] - p110.Amount;
    local v114 = v113 < 0 and 0 or v113;
    p111.Eggs[p110.Type] = v114;
    local v115 = EggTypes.Get(p110.Type);

    if v115.OnTake then
        v115.OnTake(p111, v114, p112);
    end;

    if not p110.Mute and p112 then
        Events.ServerCall("ServerItemPackEvent", p112, "Take", p110);
    end;

    if not p112 then
        local v116 = EggTypes.Get(p110.Type);

        if v116 and p110.Alert then
            local v117 = "-" .. require(game.ReplicatedStorage.NumberCommas)(p110.Amount) .. " " .. v116.DisplayName;

            if p110.Amount > 1 then
                v117 = v117 .. "s";
            end;

            AlertBoxes:Push(v117, nil, nil, p110.Unlogged, true);
        end;

        local Type = p110.Type;
        require(game.ReplicatedStorage.Gui.EggMenu).UpdateEggType(Type);
        require(game.ReplicatedStorage.Gui.PlayerActivesGui).UpdateEggTypeCount(Type);
    end;

    return true;
end;

return u1;