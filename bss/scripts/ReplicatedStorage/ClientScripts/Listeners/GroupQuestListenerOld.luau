-- Decompiled with Potassium's decompiler.

local Events = require(game.ReplicatedStorage.Events);
require(game.ReplicatedStorage.Quests);
require(game.ReplicatedStorage.ClientStatCache);
require(game.ReplicatedStorage.AlertBoxes);
require(game.ReplicatedStorage.NPCs);
local u6 = {
    StartChallenge = function(p1) -- Line: 12
        require(game.ReplicatedStorage.Gui.RoboChallengeSidePopUp).PushDialogue(nil, "Starting Group Quest Challenge!", 2);
    end,

    DialogueBox = function(p2) -- Line: 18
        print("got to dbox");
        require(game.ReplicatedStorage.Gui.RoboChallengeSidePopUp).PushDialogue(p2.Title, p2.Text, p2.Dur);
    end,

    Start = function(p3) -- Line: 26
        require(game.ReplicatedStorage.Gui.QuestMenu).StartGroupQuest(p3);
    end,

    Update = function(p4) -- Line: 45
        require(game.ReplicatedStorage.Gui.QuestMenu).UpdateGroupQuest(p4);
    end,

    Complete = function(p5) -- Line: 58
        if p5.IsChallenge then
            local RoboChallengeSidePopUp = require(game.ReplicatedStorage.Gui.RoboChallengeSidePopUp);

            if p5.Finish then
                RoboChallengeSidePopUp.PushFinish(p5.Score, p5.Amulet);
            else
                RoboChallengeSidePopUp.PushRound(p5.Round, p5.Score, p5.Amulet);
            end;
        elseif p5.Rewards then
            require(game.ReplicatedStorage.Gui.RewardsSidePopUp).Push(p5.Rewards, "Group Quest Rewards!");
        end;

        require(game.ReplicatedStorage.Gui.QuestMenu).EndGroupQuest();
    end
};
Events.ClientListen("ServerGroupQuestEvent", function(p7, p8) -- Line: 96
    -- upvalues: u6 (copy)
    local v9 = u6[p7];

    if v9 then
        v9(p8);
    end;
end);

return {};