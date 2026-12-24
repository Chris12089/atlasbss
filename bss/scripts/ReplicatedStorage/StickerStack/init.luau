-- Decompiled with Potassium's decompiler.

local u4 = {
    BUFF_NAME = "Sticker Stack",
    BOOST_DUR_BASE = 900,
    BOOST_DUR_PER_STICKER = 10,
    BOOST_DUR_MAX = 3600,
    BOOST_MODS_BASE = { {
            Type = "BaseProductionRate",
            Value = 0.2,
            Op = "Add"
        }, {
            Type = "ContainerSpaceMultiplier",
            Op = "Add",
            Value = 0.1
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Value = 0.05
        } },
    BOOST_TICKET_COST = 25,

    GetStackData = function(p1) -- Line: 21, Name: GetStackData
        local Stack = p1.Stickers.Stack;

        if not Stack then
            Stack = {
                LastAddTime = 0,
                LastActivateTime = 0,
                IDs = {}
            };
            p1.Stickers.Stack = Stack;
        end;

        if not Stack.IDs then
            Stack.IDs = {};
            Stack.LastAddTime = 0;
            Stack.LastActivateTime = 0;
        end;

        return Stack;
    end,

    IsOffCooldown = function(p2) -- Line: 41, Name: IsOffCooldown
        local ModsBySource = require(game.ReplicatedStorage.StatModifiers).GetModsBySource(p2, "Sticker Stack");

        if not ModsBySource or #ModsBySource <= 0 then
            return true;
        end;

        local v3 = ModsBySource[1];
        local Start = v3.Start;

        return v3.Dur - (require(game.ReplicatedStorage.OsTime)() - Start) <= 0;
    end
};

function u4.GetStickerStackMap(p5) -- Line: 60
    -- upvalues: u4 (copy)
    local StackData = u4.GetStackData(p5);
    local StickerTypes = require(game.ReplicatedStorage.Stickers.StickerTypes);
    local v6 = {};

    for _, v in ipairs(StackData.IDs) do
        local ByID = StickerTypes.GetByID(v);

        if ByID then
            v6[ByID.Name] = ByID;
        end;
    end;

    return v6;
end;

function u4.StickerIsInStack(p7, p8) -- Line: 77
    -- upvalues: u4 (copy)
    local v9 = require(game.ReplicatedStorage.Stickers.StickerTypes).Get(p8);

    if not v9 then
        return false;
    end;

    local ID = v9.ID;
    local StackData = u4.GetStackData(p7);

    for _, v in ipairs(StackData.IDs) do
        if ID == v then
            return true;
        end;
    end;

    return false;
end;

function u4.GetDonatableStickerFiles(p10) -- Line: 93
    -- upvalues: u4 (copy)
    local StackData = u4.GetStackData(p10);
    local v11 = {};

    for _, v in ipairs(StackData.IDs) do
        v11[tostring(v)] = true;
    end;

    local v12 = {};

    for _, v in ipairs(p10.Stickers.Book) do
        local v13 = tostring(v.TypeID);

        if not v11[v13] then
            local v14;

            if v.GetTypeDef then
                v14 = v;
            else
                print("sf not initialized to class ", v);
                v14 = require(game.ReplicatedStorage.Stickers.StickerFile).FromData(v);
            end;

            local TypeDef = v14:GetTypeDef();

            if not (TypeDef.RedeemReqs and (not TypeDef.MultiRedeem and require(game.ReplicatedStorage.StatReqs).Check(p10, TypeDef.RedeemReqs))) and TypeDef.StackBuffDesc then
                if v12[v13] then
                    if not v14:IsPlaced() then
                        v12[v13] = v14;
                    end;
                else
                    v12[v13] = v14;
                end;
            end;
        end;
    end;

    local v15 = {};

    for _, v in pairs(v12) do
        table.insert(v15, v);
    end;

    return v15;
end;

function u4.CreateModifierHeap(p16) -- Line: 166
    -- upvalues: u4 (copy)
    local math_min_ret = math.min(u4.BOOST_DUR_BASE + u4.BOOST_DUR_PER_STICKER * #p16.IDs, u4.BOOST_DUR_MAX);
    local v17 = require(game.ReplicatedStorage.StatModHeap).new({
        Source = "Sticker Stack",
        BuffName = u4.BUFF_NAME,
        Dur = math_min_ret
    });

    for _, v in ipairs(u4.BOOST_MODS_BASE) do
        v17:Add(v);
    end;

    local StickerTypes = require(game.ReplicatedStorage.Stickers.StickerTypes);

    for _, v in ipairs(p16.IDs) do
        local ByID = StickerTypes.GetByID(v);

        if ByID then
            local StackBuffs = ByID.StackBuffs;

            if StackBuffs then
                for _, v2 in ipairs(StackBuffs) do
                    v17:Add(v2);
                end;
            end;
        end;
    end;

    return v17, math_min_ret;
end;

function u4.StackCountToAnimTime(p18) -- Line: 212
    local v19 = math.max(500 - p18, 0) / 500;

    return math.pow(v19, 0.5) * 4.5 + 0.5 + 1.5;
end;

return u4;