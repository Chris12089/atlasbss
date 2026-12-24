-- Decompiled with Potassium's decompiler.

local u1 = -1;
local u2 = nil;
local u3 = nil;

return function() -- Line: 18, Name: getMsg
    -- upvalues: u1 (ref), u3 (ref), u2 (ref)
    local v4 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v4 then
        return "Error";
    end;

    local StickerSeeker = require(game.ReplicatedStorage.StickerSeeker);
    local v5 = StickerSeeker.ResolveQuestState(v4);

    if v5 == "No Sticker-Seeker Equipped" then
        return "You must equip the Sticker-Seeker to use the Sticker-Seeker Quest Machine", "Red", true, true;
    end;

    local QuestID = StickerSeeker.GetQuestID(v4);

    if v5 == "No Quest" then
        return "Begin a Sticker-Seeker Quest (Rank " .. tostring(QuestID) .. ")";
    end;

    if v5 == "Quest Complete" then
        return "Turn in your Sticker-Seeker Quest";
    end;

    if v5 ~= "Quest Unfinished" then
        return "Error";
    end;

    local v6 = tick();
    local v7 = v6 - u1;
    u1 = v6;

    if v7 <= 1 then
        if u3 < v6 then
            u3 = (1 / 0);
            local NextEggInfo, v8, v9 = require(game.ReplicatedStorage.StickerSeeker.StickerSeekerRewardGen).GetNextEggInfo(v4);

            if NextEggInfo then
                if v8 == 1 then
                    u2 = "Next Egg Reward: " .. NextEggInfo .. " Egg at Rank " .. tostring(v9);
                else
                    u2 = "Next Egg Reward: " .. tostring(v8) .. " " .. NextEggInfo .. " Eggs at Rank " .. tostring(v9);
                end;
            else
                u2 = "You\'ve earned all the Eggs!";
            end;
        end;

        return u2, nil, true, true;
    end;

    u3 = v6 + 2;
    u2 = "Your Sticker-Seeker quest is in progress...";

    return u2, nil, true, true;
end;