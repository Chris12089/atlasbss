-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = script.RoboChallengePopUp:Clone();
local u3 = script.RoboBearDialoguePopUp:Clone();
require(game.ReplicatedStorage.ScreenInfo);
require(game.ReplicatedStorage.NumberCommas);
local PopupStack = require(game.ReplicatedStorage.Gui.PopupStack);

function v1.PushDialogue(p4, p5, p6) -- Line: 19
    -- upvalues: u3 (copy), PopupStack (copy)
    local v7 = u3:Clone();

    if p4 then
        v7.TitleBar.TextLabel.Text = p4;
    end;

    if p5 then
        v7.InfoLabel.Text = p5;
    end;

    PopupStack.Push(v7, p6 or 5, true);
end;

function v1.PushRound(p8, p9, p10) -- Line: 37
    -- upvalues: u2 (copy), PopupStack (copy)
    local v11 = u2:Clone();
    v11.InfoLabel.Text = "Round " .. p8 .. " Complete!";
    v11.ScoreLabel.Text = "Score: " .. p9;
    v11.AmuletLabel.Text = "Amulet: " .. p10;
    PopupStack.Push(v11, 5, true);
end;

function v1.PushFinish(p12, p13) -- Line: 51
    -- upvalues: u2 (copy), PopupStack (copy)
    local v14 = u2:Clone();
    v14.InfoLabel.Text = "Times up!";
    v14.ScoreLabel.Text = "Final Score: " .. p12;
    v14.AmuletLabel.Text = "Amulet: " .. p13;
    PopupStack.Push(v14, 3, true);
end;

return v1;