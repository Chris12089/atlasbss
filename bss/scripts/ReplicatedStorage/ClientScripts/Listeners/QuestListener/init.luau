-- Decompiled with Potassium's decompiler.

local Events = require(game.ReplicatedStorage.Events);
local Quests = require(game.ReplicatedStorage.Quests);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
local NPCs = require(game.ReplicatedStorage.NPCs);
local u1 = {};
local u2 = false;

local function calibrate() -- Line: 13
    -- upvalues: u2 (ref), NPCs (copy)
    if u2 then
        return;
    end;

    u2 = true;
    task.wait(0.05);
    NPCs.UpdateAlerts();
    u2 = false;
end;

function u1.Complete(p3, p4, p5) -- Line: 22
    -- upvalues: ClientStatCache (copy), Quests (copy), AlertBoxes (copy)
    if p4 then
        ClientStatCache:Set("Quests", p4);
    end;

    for _, v in ipairs(p3) do
        local v6 = Quests:Get(v);

        if v6 then
            local v7 = v6.DisplayName or v;

            if type(v7) == "function" then
                v7 = v7(ClientStatCache.WaitUntilLoad(), true);
            end;

            local v8 = nil;
            local v9 = "\"" .. v7 .. "\" Complete!";

            if v6.Theme then
                if v6.Theme == "EggHunt" then
                    v9 = "🐣 " .. v9 .. " 🐣";
                    v8 = "EggHunt";
                elseif v6.Theme == "Xmas" then
                    v9 = "🎄 " .. v9 .. " 🎄";
                    v8 = "Festive2";
                end;
            end;

            AlertBoxes:Push(v9, nil, v8);

            if not v6.Theme or v6.Theme ~= "Xmas" then
                script.SoundEnd:Play();
            end;

            if v6.ClientOnComplete then
                v6.ClientOnComplete();
            end;
        end;
    end;

    if p5 then
        require(game.ReplicatedStorage.Gui.RewardsSidePopUp).Push(p5);
    end;
end;

function u1.Received(p10) -- Line: 85
    -- upvalues: Quests (copy), ClientStatCache (copy), AlertBoxes (copy)
    for _, v in ipairs(p10) do
        local v11 = Quests:Get(v);

        if v11 then
            local v12 = v11.DisplayName or v;

            if type(v12) == "function" then
                v12 = v12(ClientStatCache:Get());
            end;

            local v13 = "Quest received: \"" .. v12 .. "\"";
            local v14 = nil;

            if v11.Theme then
                if v11.Theme == "EggHunt" then
                    v13 = "🐣 " .. v13 .. " 🐣";
                    v14 = "EggHunt";
                elseif v11.Theme == "Xmas" then
                    v13 = "🎄 " .. v13 .. " 🎄";
                    v14 = "Festive";
                end;
            end;

            AlertBoxes:Push(v13, nil, v14);
            require(game.ReplicatedStorage.Gui.QuestMenu).Alert();

            if not v11.Theme or v11.Theme ~= "Xmas" then
                script.SoundStart:Play();
            end;

            if v11 and v11.ClientOnStart then
                v11.ClientOnStart();
            end;
        end;
    end;
end;

Events.ClientListen("ServerQuestEvent", function(p15, p16, p17, p18, p19) -- Line: 142
    -- upvalues: ClientStatCache (copy), u1 (copy), u2 (ref), NPCs (copy)
    ClientStatCache:Set({ "Quests" }, p17);

    if p18 then
        ClientStatCache:Set({ "Totals", "QuestPoolCounts" }, p18);
    end;

    local v20 = u1[p15];

    if v20 then
        v20(p16, p17, p19);
    end;

    require(game.ReplicatedStorage.Gui.QuestMenu).Update();
    require(game.ReplicatedStorage.Gui.BadgeMenu).Update(true);

    if u2 then
        return;
    end;

    u2 = true;
    task.wait(0.05);
    NPCs.UpdateAlerts();
    u2 = false;
end);

return {};