-- Decompiled with Potassium's decompiler.

local Events = require(game.ReplicatedStorage.Events);
require(game.ReplicatedStorage.ParticleTools);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
Events.ClientListen("BeeEmote", function(p1, p2) -- Line: 12
    local ByFEID = require(game.ReplicatedStorage.LocalAnimation.LocalBees).GetByFEID(p1);

    if not ByFEID then
        return;
    end;

    require(game.ReplicatedStorage.Emoter).Run(ByFEID.Body, p2);
end);
Events.ClientListen("BeeLevelUp", function(p3, p4, p5, p6, p7) -- Line: 30
    -- upvalues: ClientStatCache (copy)
    if p3 == "Bond" then
        if p6 then
            require(game.ReplicatedStorage.AlertBoxes):Push(p6, nil, "Pink", false);
        end;
    elseif p3 == "LevelUp" then
        local PopupStack = require(game.ReplicatedStorage.Gui.PopupStack);
        local v8 = script.BeeLevelUp:Clone();
        v8.TypeLabel.Text = p4.BeeType .. " Bee";
        v8.LvlLabel.Text = p4.LvlText;
        v8.StatRowGather.Label.Text = p4.GatherText;
        v8.StatRowEnergy.Label.Text = p4.EnergyText;
        v8.StatRowConvert.Label.Text = p4.ConversionText;
        v8.StatRowMovespeed.Label.Text = p4.MovespeedText;
        local BeeFace = v8.BeeFace;
        local v9 = require(game.ReplicatedStorage.BeeTypes):Get(p4.BeeType);
        BeeFace.Image = v9.FaceOutline;

        if p4.Gifted then
            BeeFace.BackgroundColor3 = v9.GiftedBodyColor;
            BeeFace.ImageColor3 = v9.GiftedFaceColor;
        else
            BeeFace.BackgroundColor3 = v9.BodyColor;
            BeeFace.ImageColor3 = v9.FaceColor;
        end;

        PopupStack.Push(v8, 2);
        require(game.ReplicatedStorage.Gui.QuestMenu).Update();

        if p7 then
            ClientStatCache:Set("Honeycomb", p7);
        end;
    end;
end);

return {};