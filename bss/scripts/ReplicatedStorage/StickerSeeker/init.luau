-- Decompiled with Potassium's decompiler.

local u6 = {
    ResolveQuestState = function(p1) -- Line: 51, Name: ResolveQuestState
        if not require(game.ReplicatedStorage.ItemPackages).PlayerHasEquipped({
            Category = "Collector",
            Type = "Sticker-Seeker"
        }, p1) then
            return "No Sticker-Seeker Equipped";
        end;

        local v2 = require(game.ReplicatedStorage.Quests):Progress("Sticker-Seeker", p1);

        if not v2 then
            return "No Quest";
        end;

        local v3 = true;

        for _, v in ipairs(v2) do
            if v[2] < v[3] then
                v3 = false;
                break;
            end;
        end;

        return v3 and "Quest Complete" or "Quest Unfinished";
    end,

    GetSeekerData = function(p4) -- Line: 88, Name: GetSeekerData
        local PlayerData = require(game.ReplicatedStorage.Stickers).GetPlayerData(p4);
        local Seeker = PlayerData.Seeker;

        if not Seeker then
            Seeker = {
                CachedID = 0,
                CachedTasks = {}
            };
            PlayerData.Seeker = Seeker;
        end;

        return Seeker;
    end,

    GetQuestID = function(p5) -- Line: 108, Name: GetQuestID
        return not p5 and 0 or (p5.Totals.QuestPoolCounts["Sticker-Seeker"] or 0) + 1;
    end
};

function u6.GetQuestTasks(p7) -- Line: 120
    -- upvalues: u6 (copy)
    local QuestID = u6.GetQuestID(p7);
    local SeekerData = u6.GetSeekerData(p7);

    if SeekerData.CachedID == QuestID then
        return SeekerData.CachedTasks;
    end;

    local CachedTasks = SeekerData.CachedTasks;
    local v8 = { u6.GenerateHiddenStickersTask(p7, QuestID), (u6.GeneratePollenCollectionTask(p7, QuestID)) };
    local v9 = {};

    for _, v in ipairs(CachedTasks) do
        if v.TaskTag then
            v9[v.TaskTag] = true;
        end;
    end;

    local v10 = 1;

    if QuestID >= 100 then
        v10 = v10 + 1;

        if QuestID >= 250 then
            v10 = v10 + 1;
        end;
    end;

    local v11 = u6.GenerateRandomBonusTasks(p7, QuestID, v10, v9);

    for _, v in ipairs(v11) do
        table.insert(v8, v);
    end;

    if QuestID % 10 == 0 then
        local v12 = {
            Type = "Sticker Stack Height",
            Amount = math.floor(QuestID / 2 + 0.5)
        };
        table.insert(v8, v12);
    end;

    SeekerData.CachedID = QuestID;
    SeekerData.CachedTasks = v8;

    return v8;
end;

function u6.GenerateQuestTasks(p13, p14) -- Line: 199
    -- upvalues: u6 (copy)
    local v15 = p14 or u6.GetQuestID(p13);
    local v16 = u6.GenerateHiddenStickersTask(p13, v15);
    local v17 = u6.GeneratePollenCollectionTask(p13, v15);
    local v18, v19 = u6.GenerateRandomBonusTask(p13, v15);
    local v20 = { v16, v17, v18 };

    if v15 >= 100 then
        local _, _ = u6.GenerateRandomBonusTask(p13, v15, {
            [v19] = true
        });
    end;

    if v15 % 10 == 0 then
        local v21 = {
            Type = "Sticker Stack Height",
            Amount = math.floor(v15 / 2 + 0.5)
        };
        table.insert(v20, v21);
    end;

    return v20;
end;

local u22 = {
    ["Starter Zone"] = "the Starter Zone",
    ["5 Bee Zone"] = "the 5 Bee Zone",
    ["10 Bee Zone"] = "the 10 Bee Zone",
    ["15 Bee Zone"] = "the 15 Bee Zone",
    ["20 Bee Zone"] = "the 20 Bee Zone",
    ["25 Bee Zone"] = "the 25 Bee Zone",
    ["30 Bee Zone"] = "the 30 Bee Zone",
    ["35 Bee Zone"] = "the 35 Bee Zone",
    HQ = "HQs",
    Shop = "Shops"
};
local u23 = {
    {
        Amount = 2,
        Tags = { "5 Bee Zone" }
    },
    {
        Amount = 2,
        Tags = { "10 Bee Zone" }
    },
    {
        Amount = 2,
        Tags = { "Starter Zone" }
    },
    {
        Amount = 2,
        Tags = { "20 Bee Zone", "5 Bee Zone" }
    },
    {
        Amount = 3,
        Tags = { "10 Bee Zone", "Starter Zone" }
    },
    {
        Amount = 3,
        Tags = { "5 Bee Zone", "10 Bee Zone" }
    },
    {
        Amount = 3,
        Tags = { "HQ" }
    },
    {
        Amount = 3,
        Tags = { "5 Bee Zone", "20 Bee Zone" }
    },
    {
        Amount = 3,
        Tags = { "Starter Zone", "10 Bee Zone" }
    },
    {
        Amount = 3,
        Desc = "Zones that require 10 Bees or less",
        Tags = { "Starter Zone", "5 Bee Zone", "10 Bee Zone" }
    },
    {
        Amount = 4,
        Tags = { "25 Bee Zone" }
    },
    {
        Amount = 4,
        Tags = { "10 Bee Zone", "15 Bee Zone" }
    },
    {
        Amount = 4,
        Tags = { "Shop" }
    },
    {
        Amount = 4,
        Tags = { "15 Bee Zone", "20 Bee Zone" }
    },
    {
        Amount = 4,
        Desc = "Zones that require 15 Bees or less",
        Tags = { "Starter Zone", "5 Bee Zone", "10 Bee Zone", "15 Bee Zone" }
    },
    {
        Amount = 4,
        Tags = { "Starter Zone", "25 Bee Zone" }
    },
    {
        Amount = 4,
        Tags = { "15 Bee Zone", "HQ" }
    },
    {
        Amount = 4,
        Tags = { "5 Bee Zone", "10 Bee Zone", "25 Bee Zone" }
    },
    {
        Amount = 4,
        Tags = { "Starter Zone", "20 Bee Zone" }
    },
    {
        Amount = 4,
        Desc = "Zones that require up to 20 Bees",
        Tags = { "Starter Zone", "5 Bee Zone", "10 Bee Zone", "15 Bee Zone", "20 Bee Zone" }
    },
    {
        Amount = 5,
        Tags = { "25 Bee Zone", "30 Bee Zone" }
    },
    {
        Amount = 4,
        Desc = "Zones that require 15 Bees or less",
        Tags = { "Starter Zone", "5 Bee Zone", "10 Bee Zone", "15 Bee Zone" }
    },
    {
        Amount = 4,
        Tags = { "20 Bee Zone", "25 Bee Zone", "HQ" }
    },
    {
        Amount = 5,
        Tags = { "Starter Zone" }
    },
    {
        Amount = 5,
        Tags = { "5 Bee Zone", "10 Bee Zone" }
    },
    {
        Amount = 5,
        Desc = "Zones that require up to 30 Bees",
        Tags = { "Starter Zone", "5 Bee Zone", "10 Bee Zone", "15 Bee Zone", "20 Bee Zone", "25 Bee Zone", "30 Bee Zone" }
    }
};

function u6.GenerateHiddenStickersTask(p24, p25) -- Line: 303
    -- upvalues: u6 (copy), u23 (copy), u22 (copy)
    local v26 = p25 or u6.GetQuestID(p24);
    local v27;

    if v26 <= #u23 then
        local v28 = u23[v26];
        v27 = {
            Amount = v28.Amount,
            Tags = v28.Tags
        };
    else
        v27 = {
            Amount = 5,
            Tags = {}
        };

        if v26 >= 500 then
            v27.Amount = v27.Amount + 1;
        end;

        local v29 = { {
                Tag = "Starter Zone"
            }, {
                Tag = "5 Bee Zone"
            }, {
                Tag = "10 Bee Zone"
            }, {
                Tag = "15 Bee Zone"
            }, {
                Tag = "20 Bee Zone"
            }, {
                Tag = "25 Bee Zone"
            }, {
                Tag = "Shop"
            }, {
                Tag = "HQ"
            } };

        if v26 >= 40 then
            table.insert(v29, {
                Tag = "30 Bee Zone"
            });
        end;

        if v26 >= 80 then
            table.insert(v29, {
                Tag = "35 Bee Zone"
            });
        end;

        local v30 = math.floor(p24.UserId % 100000000) + v26;
        local Random_new_ret = Random.new(v30);

        for i = 1, 3 do
            local v31 = Random_new_ret:NextInteger(1, #v29);
            local v32 = v29[v31];
            table.remove(v29, v31);
            table.insert(v27.Tags, v32.Tag);
            local _ = i;
        end;
    end;

    if not v27.Desc then
        local v33 = "";

        if #v27.Tags == 1 then
            local v34 = v27.Tags[1];
            v33 = u22[v34] or v34;
        else
            for i, v in ipairs(v27.Tags) do
                local v35 = u22[v] or v;

                if i == #v27.Tags then
                    v33 = v33 .. " or " .. v35;
                else
                    v33 = v33 .. v35;

                    if i < #v27.Tags - 1 then
                        v33 = v33 .. ", ";
                    end;
                end;
            end;
        end;

        v27.Desc = v33;
    end;

    v27.Desc = "Find " .. v27.Amount .. " Seeker-Stickers Hidden in " .. v27.Desc .. ".";

    return {
        Type = "Have Total",
        Temporary = true,
        UnitName = "Stickers",
        Tag = { "Stickers", "HiddenFound", "Sticker-Seeker" },
        Amount = v27.Amount,
        WallTags = v27.Tags,
        Description = v27.Desc
    };
end;

function u6.InitHiddenStickerTask(p36) -- Line: 433
    -- upvalues: u6 (copy)
    local Stats = require(game.ServerStorage.PlayerTools).GetStats(p36);

    if Stats then
        u6.DestroySeekerStickers(p36);
        local v37 = u6.GenerateHiddenStickersTask(Stats);
        local HiddenStickerManager = require(game.ServerStorage.HiddenStickerManager);
        HiddenStickerManager.DestroyBySource(p36, "Sticker-Seeker");

        return HiddenStickerManager.CreateStickers(p36, {
            StickerType = "Seeker",
            Lifespan = 172800,
            ExpireRegen = true,
            Source = "Sticker-Seeker",
            Count = v37.Amount + 2,
            WallTags = v37.WallTags
        });
    end;
end;

function u6.DestroySeekerStickers(p38) -- Line: 476
    require(game.ServerStorage.HiddenStickerManager).DestroyBySource(p38, "Sticker-Seeker");
end;

local function _questIDToPollenAmount(p39) -- Line: 488
    local math_clamp_ret = math.clamp((p39 - 1) / 499, 0, 1);
    local v40 = 100000 + 99900000 * math.pow(math_clamp_ret, 2.25) + 25000 * (p39 - 1);

    if p39 > 500 then
        v40 = v40 + 1000000 * (p39 - 500);
    end;

    local v41 = v40 >= 25000 and (v40 >= 100000 and (v40 >= 500000 and (v40 >= 1000000 and 50000 or 25000) or 10000) or 5000) or 1000;

    return math.floor(v40 / v41) * v41;
end;

u6._QuestIDToPollenAmount = _questIDToPollenAmount;

function u6.GeneratePollenCollectionTask(p42, p43) -- Line: 541
    -- upvalues: u6 (copy), _questIDToPollenAmount (copy)
    return {
        Type = "Collect Pollen",
        Tag = "Sticker-Seeker",
        Amount = _questIDToPollenAmount(p43 or u6.GetQuestID(p42))
    };
end;

local u44 = {
    {
        Tag = "Stickers Without Trading",
        QuestCountReq = 0,
        Odds = 7,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Description = "Collect %amount Stickers (without Trading).",
            Tag = { "Stickers", "AnyReceived" },
            SubtractTag = { "Stickers", "ReceivedBySource", "Trade" },
            Amount = { 6, 20 }
        }
    },
    {
        Tag = "Donate To Sticker Board",
        QuestCountReq = 0,
        Odds = 10,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Description = "Donate %amount Stickers to the Public Sticker Board.",
            DescriptionSingular = "Donate a Sticker to the Public Sticker Board.",
            Tag = { "Stickers", "PublicBoardDonos", "All" },
            Amount = { 1, 7 }
        }
    },
    {
        Tag = "Collect Stickers Tokens",
        QuestCountReq = 0,
        Odds = 6,
        Task = {
            Type = "Collect Tokens",
            Tag = "Sticker",
            Description = "Collect %amount Sticker Tokens.",
            Amount = { 3, 12 }
        }
    },
    {
        Tag = "Stickers From Sprouts",
        QuestCountReq = 8,
        Odds = 3,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Description = "Collect %amount Stickers from Sprouts.",
            DescriptionSingular = "Collect a Sticker from Sprouts.",
            Tag = { "Stickers", "ReceivedBySource", "Sprout" },
            Amount = { 1, 3 }
        }
    },
    {
        Tag = "Find Hidden Stickers",
        QuestCountReq = 10,
        Odds = 8,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Description = "Find %amount Hidden Stickers on Surfaces around the Map.",
            Tag = { "Stickers", "HiddenFound", "All" },
            Amount = { 7, 8 }
        }
    },
    {
        Tag = "Stickers From Tool Gathering",
        QuestCountReq = 10,
        Odds = 6,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Description = "Collect %amount Stickers spawned by your Tool while Gathering.",
            Tag = { "Stickers", "ReceivedBySource", "Found By Tool" },
            Amount = { 1, 5 }
        }
    },
    {
        Tag = "Stickers From Leaves",
        QuestCountReq = 15,
        Odds = 6,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Description = "Collect %amount Stickers from Leaves.",
            DescriptionSingular = "Collect a Sticker from Leaves.",
            Tag = { "Stickers", "ReceivedBySource", "Leaves" },
            Amount = { 1, 1 }
        }
    },
    {
        Tag = "Stickers From Bees Gathering",
        QuestCountReq = 20,
        Odds = 5,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Description = "Collect %amount Stickers found by your Bees while Gathering.",
            DescriptionSingular = "Collect a Sticker found by your Bees while Gathering.",
            Tag = { "Stickers", "ReceivedBySource", "Found By Bee" },
            Amount = { 1, 3 }
        }
    },
    {
        Tag = "Stickers From Sticker Printer",
        QuestCountReq = 25,
        Odds = 7,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Description = "Print %amount Stickers with the Sticker Printer.",
            DescriptionSingular = "Print a Sticker with the Sticker Printer.",
            Tag = { "Stickers", "ReceivedBySource", "Sticker Printer" },
            Amount = { 1, 3 }
        }
    },
    {
        Tag = "Stickers From Puffshrooms",
        QuestCountReq = 30,
        Odds = 4,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Description = "Collect %amount Stickers from Puffshrooms.",
            DescriptionSingular = "Collect a Sticker from Puffshrooms.",
            Tag = { "Stickers", "ReceivedBySource", "Puffshroom" },
            Amount = { 1, 2 }
        }
    },
    {
        Tag = "Stickers From Wild Windy Bee",
        QuestCountReq = 35,
        Odds = 4,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Description = "Collect %amount Stickers from Wild Windy Bee.",
            DescriptionSingular = "Collect a Sticker from Wild Windy Bee.",
            Tag = { "Stickers", "ReceivedBySource", "Windy Bee" },
            Amount = { 1, 1 }
        }
    },
    {
        Tag = "Discard Stickers",
        QuestCountReq = 40,
        Odds = 10,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Description = "Discard %amount Stickers.",
            Tag = { "Stickers", "Discarded", "All" },
            Amount = { 5, 25 }
        }
    },
    {
        Tag = "Stickers From Planters",
        QuestCountReq = 45,
        Odds = 3,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Description = "Collect %amount Stickers from Planters.",
            DescriptionSingular = "Collect a Sticker from Planters.",
            Tag = { "Stickers", "ReceivedBySource", "Planter" },
            Amount = { 1, 3 }
        }
    },
    {
        Tag = "Stickers From Fireflies",
        QuestCountReq = 50,
        Odds = 4,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Description = "Collect %amount Stickers from Fireflies.",
            DescriptionSingular = "Collect a Sticker from Fireflies.",
            Tag = { "Stickers", "ReceivedBySource", "Fireflies" },
            Amount = { 1, 1 }
        }
    },
    {
        Tag = "Claim From Sticker Board",
        QuestCountReq = 100,
        Odds = 4,
        Task = {
            Type = "Have Total",
            Temporary = true,
            UnitName = "Stickers",
            Description = "Collect a Sticker from the Public Sticker Board.",
            Tag = { "Stickers", "ReceivedBySource", "Public Sticker Board" },
            Amount = { 1, 1 }
        }
    }
};

function u6.GenerateRandomBonusTasks(p45, p46, p47, p48) -- Line: 864
    -- upvalues: u6 (copy), u44 (copy)
    local v49 = p46 or u6.GetQuestID(p45);
    local v50 = {};
    local v51 = 0;

    for _, v in ipairs(u44) do
        if v.QuestCountReq <= v49 and not (p48 and p48[v.Tag]) then
            table.insert(v50, { v, v.Odds });
            v51 = v51 + v.Odds;
        end;
    end;

    local v52 = (math.floor(p45.UserId % 99111111) + v49 * 2) % 200000000;
    local math_floor_ret = math.floor(v52);
    local Random_new_ret = Random.new(math_floor_ret);
    local RandomPools = require(game.ReplicatedStorage.RandomPools);

    local function v53() -- Line: 891
        -- upvalues: Random_new_ret (copy)
        return Random_new_ret:NextNumber();
    end;

    local v54 = {};

    for i = 1, p47 do
        local v55 = RandomPools.SelectFromOrderedList(v50, v53, v51);
        local Task = v55.Task;
        v51 = v51 - v55.Odds;
        local _ = i;

        for i2, v in ipairs(v50) do
            if v[1] == v55 then
                table.remove(v50, i2);
            end;
        end;

        local v56 = {};

        for i2, v in pairs(Task) do
            v56[i2] = v;
        end;

        local v57 = v56.Amount[1];
        local v58 = v56.Amount[2];
        local math_floor_ret2 = math.floor((v49 - 1) / 149);
        local math_clamp_ret = math.clamp(math_floor_ret2, 0, 1);
        local math_floor_ret3 = math.floor(v57 + (v58 - v57) * math_clamp_ret + 0.5);
        v56.Amount = math_floor_ret3;
        local Description = v56.Description;

        if math_floor_ret3 == 1 and v56.DescriptionSingular then
            Description = v56.DescriptionSingular;
        else
            local string_find_ret = string.find(Description, "%amount");

            if string_find_ret and string_find_ret > 0 then
                local string_sub_ret = string.sub(Description, 1, string_find_ret - 2);
                local string_sub_ret2 = string.sub(Description, string_find_ret + 7);
                Description = string_sub_ret .. tostring(math_floor_ret3) .. " " .. string_sub_ret2;
            end;
        end;

        v56.Description = Description;
        v56.DescriptionSingular = nil;
        v56.TaskTag = v55.Tag;
        table.insert(v54, v56);
    end;

    return v54;
end;

function u6.GetQuestRewards(p59) -- Line: 967
    return require(script.StickerSeekerRewardGen).GenerateRewards(p59);
end;

function u6.Test() -- Line: 986
    -- upvalues: u6 (copy)
    local v60 = {
        UserId = 1,
        Totals = {
            QuestPoolCounts = {
                ["Sticker-Seeker"] = 499
            }
        }
    };

    for i = 1, 501 do
        local QuestTasks = u6.GetQuestTasks(v60);
        local QuestID = u6.GetQuestID(v60);
        print("QUEST ", QuestID, ": ", QuestTasks);
        local QuestPoolCounts = v60.Totals.QuestPoolCounts;
        QuestPoolCounts["Sticker-Seeker"] = QuestPoolCounts["Sticker-Seeker"] + 1;
        local _ = i;
    end;
end;

return u6;