-- Decompiled with Potassium's decompiler.

local Stickers = require(game.ReplicatedStorage.Stickers);
local u22 = {
    Sticker = {
        StickerIDOffset = 0,
        HasStickerPart = true,
        MassPeelable = true,
        NumReal = 0,
        Icon = "rbxassetid://15449227981",

        PlayerHasEquipped = function(p1, p2) -- Line: 20, Name: PlayerHasEquipped
        end
    },
    ["Hive Skin"] = {
        LimitToOne = true,
        MassPeelable = false,
        HasStickerPart = false,
        NumReal = 0,
        Icon = "rbxassetid://15448476893",
        StickerIDOffset = Stickers.ID_OFFSET_HIVE_SKINS,

        OnEquip = function(p3, p4) -- Line: 38, Name: OnEquip
            require(game.ServerStorage.HoneycombManager.HiveModelManager).PlayerEquipSticker(p3, p4);
        end,

        OnUnequip = function(p5, p6) -- Line: 44, Name: OnUnequip
            print("trying to unequip ", p6:GetTypeName());
            require(game.ServerStorage.HoneycombManager.HiveModelManager).PlayerUnequipSticker(p5, p6);
        end,

        PlayerHasEquipped = function(p7, p8) -- Line: 53, Name: PlayerHasEquipped
            return p8:GetTypeDef().HiveSkinType == p7.EquippedHive;
        end
    },
    Voucher = {
        HasStickerPart = true,
        MassPeelable = true,
        NumReal = 0,
        Icon = "rbxassetid://17153563625",
        StickerIDOffset = Stickers.ID_OFFSET_VOUCHER,

        PlayerHasEquipped = function(p9, p10) -- Line: 72, Name: PlayerHasEquipped
        end
    },
    ["Cub Skin"] = {
        LimitToOne = true,
        HasStickerPart = true,
        MassPeelable = false,
        NumReal = 0,
        Icon = "rbxassetid://15448473860",
        StickerIDOffset = Stickers.ID_OFFSET_CUB_SKINS,

        OnGive = function(p11, p12) -- Line: 89, Name: OnGive
            local CubSkinType = p12:GetTypeDef().CubSkinType;

            if CubSkinType == "Black" then
                return;
            end;

            require(game.ServerStorage.PlayerTools).GiveItem(p11, {
                Category = "CubBuddy",
                Type = CubSkinType
            });
        end,

        OnTake = function(p13, p14) -- Line: 106, Name: OnTake
            local PlayerTools = require(game.ServerStorage.PlayerTools);
            local Stats = PlayerTools.GetStats(p13);

            if not Stats then
                return;
            end;

            local v15, _, _ = require(game.ReplicatedStorage.Stickers).SearchPlayerStatsForType(Stats, p14:GetTypeName(), "Book");

            if v15 then
                return;
            end;

            local CubSkinType = p14:GetTypeDef().CubSkinType;

            if CubSkinType == "Black" then
                return;
            end;

            PlayerTools.TakeItem(p13, {
                Category = "CubBuddy",
                Type = CubSkinType
            });
        end,

        OnEquip = function(p16, p17) -- Line: 135, Name: OnEquip
            print("equipping ", p17:GetTypeName());
            local v18 = {
                Category = "CubBuddy",
                Type = p17:GetTypeDef().CubSkinType
            };
            require(game.ServerStorage.PlayerTools).EquipItem(p16, v18);
        end,

        OnUnequip = function(p19, p20) -- Line: 152, Name: OnUnequip
            print("unequipping ", p20:GetTypeName());
            local v21 = {
                Category = "CubBuddy",
                Type = p20:GetTypeDef().CubSkinType
            };
            require(game.ServerStorage.PlayerTools).UnequipItem(p19, v21);
        end
    }
};
local u23 = {};

for i, v in pairs(u22) do
    v.Name = i;
end;

function u23.Get(p24) -- Line: 176
    -- upvalues: u22 (copy)
    return u22[p24];
end;

function u23.GetTypes() -- Line: 180
    -- upvalues: u22 (copy)
    return u22;
end;

local u25 = nil;

function u23.GetStickersOfType(p26) -- Line: 187
    -- upvalues: u25 (ref), u22 (copy)
    if not u25 then
        u25 = {};

        for i, _ in pairs(u22) do
            u25[i] = {};
        end;

        local StickerTypes = require(game.ReplicatedStorage.Stickers.StickerTypes);
        local Types = StickerTypes.GetTypes();

        for i, v in pairs(Types) do
            table.insert(u25[v.CosmeticType or "Sticker"], i);
        end;

        for i, v in pairs(u25) do
            local v27 = 0;

            for _, v2 in ipairs(v) do
                local v28 = StickerTypes.Get(v2);

                if not (v28.Test or (v28.System or v28.HiddenFromIndex)) then
                    v27 = v27 + 1;
                end;
            end;

            u22[i].NumReal = v27;
        end;
    end;

    return u25[p26];
end;

function u23.GetNumReal(p29) -- Line: 235
    -- upvalues: u23 (copy), u22 (copy)
    u23.GetStickersOfType(p29);

    return u22[p29].NumReal;
end;

return u23;