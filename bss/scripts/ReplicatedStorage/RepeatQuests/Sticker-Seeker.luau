-- Decompiled with Potassium's decompiler.

local StickerSeeker = require(game.ReplicatedStorage.StickerSeeker);
local v1 = {};
table.insert(v1, {
    Name = "Sticker-Seeker",
    Repeatable = true,
    NPC = "Sticker-Seeker",
    Pool = "Sticker-Seeker",

    DisplayName = function(p2, p3) -- Line: 10, Name: DisplayName
        -- upvalues: StickerSeeker (copy)
        local QuestID = StickerSeeker.GetQuestID(p2);

        if p3 then
            QuestID = QuestID - 1;
        end;

        return "🔎 Sticker-Seeker: Rank " .. QuestID;
    end,

    Requirements = { {
            Type = "Have Bees",
            Amount = 20
        } },
    Tasks = StickerSeeker.GetQuestTasks,
    Rewards = StickerSeeker.GetQuestRewards,

    OnStart = function(p4) -- Line: 33, Name: OnStart
        -- upvalues: StickerSeeker (copy)
        print("$$$$$$$  Sticker Seeker On Start");

        return StickerSeeker.InitHiddenStickerTask(p4);
    end
});

return {
    Cooldown = 0,
    Quests = v1,
    QuestNames = { "Sticker-Seeker" }
};