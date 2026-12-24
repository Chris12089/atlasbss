-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2
    local Stats = require(game.ServerStorage.PlayerTools).GetStats(p1);

    if not Stats then
        return;
    end;

    local v2 = require(game.ReplicatedStorage.StickerSeeker).ResolveQuestState(Stats);

    if v2 == "No Sticker-Seeker Equipped" then
        return;
    end;

    local QuestManager = require(game.ServerStorage.QuestManager);

    if v2 == "No Quest" then
        QuestManager.GiveQuestFromPool(p1, "Sticker-Seeker");

        return;
    end;

    if v2 == "Quest Complete" then
        QuestManager.CompleteQuestFromPool(p1, "Sticker-Seeker");

        return;
    end;

    if v2 == "Quest Unfinished" then
    end;
end;