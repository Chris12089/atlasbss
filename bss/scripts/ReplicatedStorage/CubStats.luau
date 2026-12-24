-- Decompiled with Potassium's decompiler.

return {
    New = function(p1, p2) -- Line: 5, Name: New
        return {
            Name = "Buddy",
            BirthPlaytime = nil,
            EquippedPlaytime = 0,
            Age = 0,
            Lvl = 1,
            LastGiftTime = nil,
            Type = p1 or "Basic",
            Skin = p2 or "Black",
            BirthTime = require(game.ReplicatedStorage.OsTime)(),
            GiftTimes = {}
        };
    end
};