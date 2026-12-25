-- Decompiled with Potassium's decompiler.

local CameraTools = require(game.ReplicatedStorage.CameraTools);
local NPCs = require(game.ReplicatedStorage.NPCs);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local StatReqs = require(game.ReplicatedStorage.StatReqs);
require(game.ReplicatedStorage.Quests);
local Events = require(game.ReplicatedStorage.Events);
local Translate = require(game.ReplicatedStorage.Translate);
local u1 = nil;
pcall(function() -- Line: 23
    -- upvalues: u1 (ref)
    u1 = require(game.ReplicatedStorage.NPCTree);
end);
local u2 = {};
local u3 = nil;
pcall(function() -- Line: 32
    -- upvalues: u3 (ref)
    u3 = require(game.ReplicatedStorage.NPCWalk);
end);
local u4 = nil;
local u5 = nil;
local u6 = nil;

local function getStickerGiveWarning() -- Line: 43
    -- upvalues: u6 (ref)
    if u6 == nil then
        local success, result = pcall(function() -- Line: 45
            return require(game.ReplicatedStorage.Gui.StickerGiveWarning);
        end);
        u6 = success and result and result or false;
    end;

    return u6 or nil;
end;

local u7 = false;
local u8 = 0;
local u9 = nil;
local Init = script:WaitForChild("Init");
local Update = script:WaitForChild("Update");
script:WaitForChild("Close");
local LocalPlayer = game:GetService("Players").LocalPlayer;
local ScreenGui = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui");
local ActivateButton = ScreenGui:WaitForChild("ActivateButton");
local NPC = ScreenGui:WaitForChild("NPC");
local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local u10;

if GuiService:IsTenFootInterface() then
    NPC.GamepadButtonIcon.Image = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonX);
    NPC.GamepadButtonIcon.Visible = true;
    u10 = "Press to continue";
else
    u10 = UserInputService.TouchEnabled and "Tap to continue" or "Click to continue";
end;

NPC.CommandTag.Text = u10;
local u11 = {};
table.insert(u11, NPC.OptionFrame:FindFirstChild("Option" .. 1));
table.insert(u11, NPC.OptionFrame:FindFirstChild("Option" .. 2));
table.insert(u11, NPC.OptionFrame:FindFirstChild("Option" .. 3));
local u12 = 0;
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local NameTag = NPC:WaitForChild("NameTag");
LocalPlayer:WaitForChild("PlayerScripts");
local u13 = nil;
local u14 = nil;
local u15 = nil;
local u16 = false;
local u17 = nil;
local u18 = nil;
local u19 = nil;
local u20 = nil;
local u21 = false;
local u22 = nil;
local u23 = nil;
local u24 = nil;
local u25 = false;
local u26 = nil;
local u27 = 0;
local u28 = nil;

local function registerCutscene(u29, p30) -- Line: 148
    -- upvalues: u24 (ref)
    if u24 then
        u24:Destroy();
    end;

    u24 = u29;

    if u29 then
        u29:DoOnComplete(function() -- Line: 168
            -- upvalues: u24 (ref), u29 (copy)
            if u24 ~= u29 then
                return;
            end;

            u24 = nil;
        end);
    end;
end;

local function delayPresses(p31) -- Line: 184
    -- upvalues: u27 (ref), NPC (copy)
    if not p31 or p31 <= 0 then
        return;
    end;

    u27 = os.clock() + p31;
    NPC.CommandTag.Text = "";
end;

local function clearOptions() -- Line: 211
    -- upvalues: u22 (ref), u21 (ref), u23 (ref), NPC (copy), GuiService (copy)
    u22 = nil;
    u21 = false;
    u23 = nil;

    if NPC.OptionFrame.Visible then
        NPC.OptionFrame.Visible = false;
        GuiService:RemoveSelectionGroup("NPCDialogueOptions");
        GuiService.GuiNavigationEnabled = false;
        GuiService.SelectedObject = nil;
    end;
end;

local function closeReset() -- Line: 229
    -- upvalues: u22 (ref), u21 (ref), u23 (ref), NPC (copy), GuiService (copy), u17 (ref), u18 (ref), u19 (ref), u20 (ref), u15 (ref), u14 (ref), u13 (ref), u26 (ref), u7 (ref), u9 (ref), CameraTools (copy), u24 (ref), u10 (ref), u25 (ref)
    u22 = nil;
    u21 = false;
    u23 = nil;

    if NPC.OptionFrame.Visible then
        NPC.OptionFrame.Visible = false;
        GuiService:RemoveSelectionGroup("NPCDialogueOptions");
        GuiService.GuiNavigationEnabled = false;
        GuiService.SelectedObject = nil;
    end;

    u17 = nil;
    u18 = nil;
    u19 = nil;
    u21 = false;
    u20 = nil;
    u22 = nil;
    u23 = nil;
    u15 = nil;
    u14 = nil;
    u13 = nil;
    u26 = nil;
    u7 = false;
    u9 = nil;
    CameraTools.CFrame = nil;

    if u24 then
        u24:Destroy();
        u24 = nil;
        NPC.CommandTag.Text = u10;
    end;

    if u25 then
        u25 = false;
        NPC.CommandTag.Text = u10;
    end;
end;

local function forceLeave() -- Line: 265
    -- upvalues: u16 (ref)
    u16 = true;
end;

local function makeIncomingText(p32) -- Line: 273
    -- upvalues: u20 (ref)
    u20 = {
        Index = 1
    };

    if type(p32) == "string" then
        u20.Text = { p32 };
    else
        u20.Text = p32;
    end;

    function u20.Get() -- Line: 286
        -- upvalues: u20 (ref)
        if u20.Index > #u20.Text then
            return nil;
        end;

        local v33 = u20.Text[u20.Index];
        u20.Index = u20.Index + 1;

        return v33;
    end;
end;

local function resolveDialogueText(p34) -- Line: 305
    -- upvalues: resolveDialogueText (copy), u24 (ref), u27 (ref), NPC (copy), ClientStatCache (copy), u3 (ref)
    if not p34 then
        return nil;
    end;

    if typeof(p34) == "function" then
        p34 = p34();
        resolveDialogueText(p34);

        if not p34 then
            return nil;
        end;
    end;

    if typeof(p34) == "string" then
        return p34;
    end;

    if p34.Cutscene then
        local u35, _ = p34.Cutscene();

        if u24 then
            u24:Destroy();
        end;

        u24 = u35;

        if u35 then
            u35:DoOnComplete(function() -- Line: 168
                -- upvalues: u24 (ref), u35 (copy)
                if u24 ~= u35 then
                    return;
                end;

                u24 = nil;
            end);
        end;
    end;

    if p34.EndCutscene then
        if u24 then
            u24:Destroy();
        end;

        u24 = nil;
    end;

    if p34.Action then
        p34.Action();
    end;

    if p34.DelayPresses then
        local DelayPresses = p34.DelayPresses;

        if DelayPresses and DelayPresses > 0 then
            u27 = os.clock() + DelayPresses;
            NPC.CommandTag.Text = "";
        end;
    end;

    if not p34.IfHasMet then
        if p34.IfHasQuest then
            if require(game.ReplicatedStorage.Quests):ActivatedQuests(p34.IfHasQuest.Quest, ClientStatCache:Get()) then
                return resolveDialogueText(p34.IfHasQuest.Say);
            end;

            return resolveDialogueText(p34.Otherwise);
        end;

        if p34.Text then
            return resolveDialogueText(p34.Text);
        end;

        return nil;
    end;

    local v36 = ClientStatCache:Get().NPCs[p34.IfHasMet.NPC] ~= nil;
    local v37;

    if u3 then
        local HasMet = u3.HasMet;
        local v38 = ClientStatCache:Get();
        local v39;
        v39, v37 = pcall(HasMet, v38, p34.IfHasMet.NPC);

        if v39 then
            if type(v37) ~= "boolean" then
                v37 = v36;
            end;
        else
            v37 = v36;
        end;
    else
        v37 = v36;
    end;

    if v37 then
        return resolveDialogueText(p34.IfHasMet.Say);
    end;

    return resolveDialogueText(p34.Otherwise);
end;

local function updateOptionText() -- Line: 381
    -- upvalues: u22 (ref), ClientStatCache (copy), StatReqs (copy), u11 (copy), resolveDialogueText (copy)
    if not u22 then
        return;
    end;

    for i, v in ipairs(u22) do
        local v40 = ClientStatCache:Get();
        local v41 = not v.Requirements or StatReqs.Check(v40, v.Requirements);
        local v42 = u11[i];

        if v41 then
            v42.TextTransparency = 0;
            v42.AutoButtonColor = true;
        else
            v42.TextTransparency = 0.65;
            v42.AutoButtonColor = false;
        end;

        v42.Visible = true;
        v42.Text = "   • " .. resolveDialogueText(v.Text);
    end;

    if #u22 < 3 then
        for i = #u22 + 1, 3 do
            u11[i].Visible = false;
            local _ = i;
        end;
    end;
end;

local function finishDialogue() -- Line: 425
    -- upvalues: u22 (ref), NPC (copy), updateOptionText (copy), u12 (ref), u11 (copy), u16 (ref), u3 (ref), u14 (ref), ClientStatCache (copy), u26 (ref), u4 (ref), u5 (ref), Events (copy), u13 (ref), u23 (ref), u18 (ref), u17 (ref), u19 (ref)
    if u22 then
        local Visible = NPC.OptionFrame.Visible;
        NPC.OptionFrame.Visible = true;
        updateOptionText();

        if not Visible then
            u12 = os.clock();

            if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
                game.GamepadService:DisableGamepadCursor();
                local GuiService2 = game:GetService("GuiService");
                GuiService2.GuiNavigationEnabled = true;
                GuiService2:AddSelectionTuple("NPCDialogueOptions", unpack(u11));
                GuiService2.SelectedObject = u11[1];
            end;
        end;

        u16 = false;

        return;
    end;

    if u3 and u14 then
        pcall(function() -- Line: 475
            -- upvalues: ClientStatCache (ref), u3 (ref), u26 (ref), u14 (ref), u4 (ref), u5 (ref), Events (ref), u13 (ref)
            local v43 = ClientStatCache:Get();

            if u3.IsOn(v43) ~= true then
                return;
            end;

            local v44 = u26 or u14.Events[u4];

            if not v44 then
                return;
            end;

            local v45 = u3.IdOf(u14, v44);

            if not v45 then
                return;
            end;

            local v46 = u26 and "" or (u5 or "");
            u3.Finish(u14, v43, v45, v46);
            Events.ClientCall("NPCTalkFinished", u13, v45, v46);
        end);
    end;

    if u23 then
        Events.ClientCall("SelectNPCOption", u23);
        u23 = nil;
    end;

    if u18 ~= nil then
        if u18.GiveQuest then
            Events.ClientCall("GiveQuest", u18.GiveQuest);
        elseif u18.GiveQuestFromPool then
            Events.ClientCall("GiveQuestFromPool", u18.GiveQuestFromPool);
        elseif u18.CompleteQuestFromPool then
            Events.ClientCall("CompleteQuestFromPool", u18.CompleteQuestFromPool);
        elseif u18.CompleteQuest then
            Events.ClientCall("CompleteQuest", u18.CompleteQuest);
        elseif u18.Action then
            u18.Action();
        end;
    end;

    u16 = true;
    u17 = nil;
    u19 = nil;
end;

local function incrementDialogue() -- Line: 544
    -- upvalues: u16 (ref), u19 (ref), u17 (ref), u20 (ref), finishDialogue (copy), resolveDialogueText (copy), NPC (copy), incrementDialogue (copy)
    if u16 then
        return;
    end;

    if u19 == nil then
        return;
    end;

    if u17 == nil then
        return;
    end;

    local v47;

    if u20 then
        v47 = u20.Get();

        if not v47 then
            u20 = nil;
        end;
    else
        v47 = nil;
    end;

    if not v47 then
        u19 = u19 + 1;

        if u19 > #u17 then
            return finishDialogue();
        end;

        v47 = u17[u19];
    end;

    local v48 = resolveDialogueText(v47);

    if not v48 then
        incrementDialogue();

        return;
    end;

    if v48 == "#Invisible" then
        NPC.Visible = false;

        return;
    end;

    NPC.Visible = true;
    local TextBox = NPC:WaitForChild("TextBox");
    TextBox.TextScaled = false;
    TextBox.Text = v48;
    TextBox.TextScaled = not TextBox.TextFits;
end;

local u49 = nil;
local u50 = nil;
local u51 = 0;

local function textBoxClick(p52) -- Line: 630
    -- upvalues: u25 (ref), u27 (ref), u51 (ref), u49 (ref), NPC (copy), u50 (ref), incrementDialogue (copy)
    if u25 then
        return;
    end;

    if u27 and os.clock() < u27 then
        return;
    end;

    local os_clock_ret = os.clock();

    if os_clock_ret - u51 < 0.05 then
        return;
    end;

    u51 = os_clock_ret;

    if not u49 then
        u49 = NPC.Position;
        u50 = u49 + UDim2.new(0, 0, 0, NPC.Size.Y.Offset * 0.065);
    end;

    incrementDialogue();
    NPC.Position = u50;
    NPC:TweenPosition(u49, Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.12);
end;

NPC:WaitForChild("ButtonOverlay").MouseButton1Click:Connect(function(p53) -- Line: 655
    -- upvalues: textBoxClick (copy)
    textBoxClick(p53);
end);

local function spawnDialogueBox(u54, u55, u56) -- Line: 718
    -- upvalues: u9 (ref), u6 (ref), ClientStatCache (copy), u17 (ref), u19 (ref), u18 (ref), NPC (copy), u7 (ref), u8 (ref), u14 (ref), NameTag (copy), u16 (ref), spawnDialogueBox (copy), resolveDialogueText (copy), u22 (ref)
    if u55 and u9 ~= u55 then
        if u6 == nil then
            local success, result = pcall(function() -- Line: 45
                return require(game.ReplicatedStorage.Gui.StickerGiveWarning);
            end);
            u6 = success and result or false;
        end;

        local u57 = u6 or nil;
        local v58, u59;

        if u57 then
            v58, u59 = pcall(u57.StickersTaken, u55, ClientStatCache:Get());
        else
            v58 = false;
            u59 = nil;
        end;

        if v58 and u59 then
            u17 = { "" };
            u19 = 1;
            u18 = nil;
            NPC.TextBox.Text = "";
            NPC.Visible = false;
            u7 = true;
            u8 = u8 + 1;
            local u60 = u8;
            local u61 = u14;
            local Text = NameTag.Text;
            task.spawn(function() -- Line: 749
                -- upvalues: u57 (copy), Text (copy), u59 (ref), u60 (copy), u8 (ref), u7 (ref), u14 (ref), u61 (copy), u16 (ref), u9 (ref), u55 (copy), NPC (ref), spawnDialogueBox (ref), u54 (ref), u56 (copy)
                local success, result = pcall(u57.Ask, Text, u59);

                if u60 ~= u8 then
                    return;
                end;

                u7 = false;

                if u14 ~= u61 or u16 then
                    return;
                end;

                if not success or result ~= true then
                    u16 = true;

                    return;
                end;

                u9 = u55;
                NPC.Visible = true;
                spawnDialogueBox(u54, u55, u56);
            end);

            return;
        end;
    end;

    local v62 = typeof(u54);

    if v62 == "function" then
        u54 = u54();
        spawnDialogueBox(u54, u55, u56);
    else
        local _ = v62 == "table";
    end;

    u17 = u54;
    u19 = 1;
    u18 = u55;
    local v63 = resolveDialogueText(u17[1]);

    if not v63 then
        print("no dialogue text for d ");
        print(u54);
        v63 = "nil";
    end;

    NPC.TextBox.TextScaled = false;
    NPC.TextBox.Text = v63;
    NPC.TextBox.TextScaled = not NPC.TextBox.TextFits;

    if u56 then
        u22 = u56;
    end;
end;

local u64 = nil;

local function selectOption(p65) -- Line: 819
    -- upvalues: u22 (ref), ClientStatCache (copy), StatReqs (copy), u23 (ref), u21 (ref), NPC (copy), GuiService (copy), spawnDialogueBox (copy), u17 (ref), u19 (ref), u18 (ref), resolveDialogueText (copy), u64 (ref), u26 (ref)
    if u22 == nil then
        return;
    end;

    local v66 = u22[p65];

    if not v66 then
        return;
    end;

    if v66.Requirements then
        local v67 = ClientStatCache:Get();

        if not StatReqs.Check(v67, v66.Requirements) then
            return;
        end;
    end;

    if v66.SafeSelectionText and not require(game.ReplicatedStorage.Gui.QuestionBox).Ask(v66.SafeSelectionText) then
        return;
    end;

    u23 = v66.ActionTag;
    u21 = false;
    u22 = nil;

    if NPC.OptionFrame.Visible then
        NPC.OptionFrame.Visible = false;
        GuiService:RemoveSelectionGroup("NPCDialogueOptions");
        GuiService.GuiNavigationEnabled = false;
        GuiService.SelectedObject = nil;
    end;

    if not v66.Response then
        u64(false, u26);

        return;
    end;

    local Say = v66.Response.Say;
    local v68 = typeof(Say);

    if v68 == "function" then
        Say = Say();
        spawnDialogueBox(Say, nil, nil);
    else
        local _ = v68 == "table";
    end;

    u17 = Say;
    u19 = 1;
    u18 = nil;
    local v69 = resolveDialogueText(u17[1]);

    if not v69 then
        print("no dialogue text for d ");
        print(Say);
        v69 = "nil";
    end;

    NPC.TextBox.TextScaled = false;
    NPC.TextBox.Text = v69;
    NPC.TextBox.TextScaled = not NPC.TextBox.TextFits;
end;

for i, v in ipairs(u11) do
    v.MouseButton1Click:Connect(function(p70) -- Line: 886
        -- upvalues: u12 (ref), selectOption (copy), i (copy)
        if os.clock() - u12 < 0.2 then
            return;
        end;

        selectOption(i);
    end);
end;

local function updateMenu(p71, p72) -- Line: 898
    -- upvalues: NPCs (copy), u13 (ref), u4 (ref), u5 (ref), u1 (ref), u2 (ref), u14 (ref), ClientStatCache (copy), u26 (ref), u23 (ref), spawnDialogueBox (copy), u17 (ref), u19 (ref), u18 (ref), resolveDialogueText (copy), NPC (copy), u22 (ref)
    local v73, v74 = NPCs.ResolveEventPhase(u13);
    u4 = v73;
    u5 = v74;

    if u1 and u1.TREE_ENABLED then
        if p72 then
            u2[p72] = true;
        end;

        local Pick = u1.Pick;
        local v75 = ClientStatCache:Get();
        local success, result = pcall(Pick, u14, v75, v73, v74, u2);

        if success and result then
            u26 = result.OverrideEvent;

            if result.ActionTag then
                u23 = result.ActionTag;
            end;

            spawnDialogueBox(result.Say, result.OnComplete, result.Options);

            return;
        end;
    end;

    local v76 = u14.Events[v73];
    local Type = v76.Type;
    local v77, v78 = NPCs.ResolveOverrideEvent(u13, p72);

    if v74 == "Finish" then
        local v79;

        if v77 then
            v79 = v77.Type == "Dialogue";
        else
            v79 = v77;
        end;

        if not v79 then
            if Type == "Single Quest" then
                u26 = nil;
                spawnDialogueBox(v76.Finish.Say, {
                    CompleteQuest = v76.Quest
                });

                return;
            end;

            if Type == "Repeat Quest" then
                u26 = nil;
                spawnDialogueBox(v76.Finish.Say, {
                    CompleteQuestFromPool = v76.QuestPool
                });

                return;
            end;
        end;
    end;

    if not p71 and v77 then
        if v77.Type ~= "Single Quest" then
            local Start = v77.Start;

            if Start.ActionTag then
                u23 = Start.ActionTag;
            end;

            u26 = v77;
            local Say = Start.Say;
            local Options = v77.Options;
            local v80 = typeof(Say);

            if v80 == "function" then
                Say = Say();
                spawnDialogueBox(Say, nil, Options);
            else
                local _ = v80 == "table";
            end;

            u17 = Say;
            u19 = 1;
            u18 = nil;
            local v81 = resolveDialogueText(u17[1]);

            if not v81 then
                print("no dialogue text for d ");
                print(Say);
                v81 = "nil";
            end;

            NPC.TextBox.TextScaled = false;
            NPC.TextBox.Text = v81;
            NPC.TextBox.TextScaled = not NPC.TextBox.TextFits;

            if Options then
                u22 = Options;
            end;

            return;
        end;

        if v78 == "Start" then
            u26 = v77;
            spawnDialogueBox(v77.Start.Say, {
                GiveQuest = v77.Quest
            });

            return;
        end;

        if v78 ~= "Ongoing" then
            u26 = v77;
            spawnDialogueBox(v77.Finish.Say, {
                CompleteQuest = v77.Quest
            });

            return;
        end;

        if v77.Ongoing then
            u26 = v77;
            local Say = v77.Ongoing.Say;
            local v82 = typeof(Say);

            if v82 == "function" then
                Say = Say();
                spawnDialogueBox(Say, nil, nil);
            else
                local _ = v82 == "table";
            end;

            u17 = Say;
            u19 = 1;
            u18 = nil;
            local v83 = resolveDialogueText(u17[1]);

            if not v83 then
                print("no dialogue text for d ");
                print(Say);
                v83 = "nil";
            end;

            NPC.TextBox.TextScaled = false;
            NPC.TextBox.Text = v83;
            NPC.TextBox.TextScaled = not NPC.TextBox.TextFits;

            return;
        end;
    end;

    u26 = nil;

    if Type == "Single Quest" then
        if v74 == "Unready" then
            local Unready = v76.Unready;
            local Say = (Unready == nil and {
                Say = { "Hmm..." }
            } or Unready).Say;
            local v84 = typeof(Say);

            if v84 == "function" then
                Say = Say();
                spawnDialogueBox(Say, nil, nil);
            else
                local _ = v84 == "table";
            end;

            u17 = Say;
            u19 = 1;
            u18 = nil;
            local v85 = resolveDialogueText(u17[1]);

            if not v85 then
                print("no dialogue text for d ");
                print(Say);
                v85 = "nil";
            end;

            NPC.TextBox.TextScaled = false;
            NPC.TextBox.Text = v85;
            NPC.TextBox.TextScaled = not NPC.TextBox.TextFits;

            return;
        end;

        if v74 == "Start" then
            spawnDialogueBox(v76.Start.Say, {
                GiveQuest = v76.Quest
            });

            return;
        end;

        if v74 ~= "Ongoing" then
            spawnDialogueBox(v76.Finish.Say, {
                CompleteQuest = v76.Quest
            });

            return;
        end;

        local Say = v76.Ongoing.Say;
        local v86 = typeof(Say);

        if v86 == "function" then
            Say = Say();
            spawnDialogueBox(Say, nil, nil);
        else
            local _ = v86 == "table";
        end;

        u17 = Say;
        u19 = 1;
        u18 = nil;
        local v87 = resolveDialogueText(u17[1]);

        if not v87 then
            print("no dialogue text for d ");
            print(Say);
            v87 = "nil";
        end;

        NPC.TextBox.TextScaled = false;
        NPC.TextBox.Text = v87;
        NPC.TextBox.TextScaled = not NPC.TextBox.TextFits;

        return;
    end;

    if Type ~= "Repeat Quest" then
        if Type == "Options" then
            if v74 == "Unready" then
                local Say = v76.Unready.Say;
                local v88 = typeof(Say);

                if v88 == "function" then
                    Say = Say();
                    spawnDialogueBox(Say, nil, nil);
                else
                    local _ = v88 == "table";
                end;

                u17 = Say;
                u19 = 1;
                u18 = nil;
                local v89 = resolveDialogueText(u17[1]);

                if not v89 then
                    print("no dialogue text for d ");
                    print(Say);
                    v89 = "nil";
                end;

                NPC.TextBox.TextScaled = false;
                NPC.TextBox.Text = v89;
                NPC.TextBox.TextScaled = not NPC.TextBox.TextFits;

                return;
            end;

            if v74 == "Start" then
                local Say = v76.Start.Say;
                local Options = v76.Options;
                local v90 = typeof(Say);

                if v90 == "function" then
                    Say = Say();
                    spawnDialogueBox(Say, nil, Options);
                else
                    local _ = v90 == "table";
                end;

                u17 = Say;
                u19 = 1;
                u18 = nil;
                local v91 = resolveDialogueText(u17[1]);

                if not v91 then
                    print("no dialogue text for d ");
                    print(Say);
                    v91 = "nil";
                end;

                NPC.TextBox.TextScaled = false;
                NPC.TextBox.Text = v91;
                NPC.TextBox.TextScaled = not NPC.TextBox.TextFits;

                if Options then
                    u22 = Options;
                end;

                return;
            end;

            if v74 == "Ongoing" then
                local Say = v76.Ongoing.Say;
                local Options = v76.Options;
                local v92 = typeof(Say);

                if v92 == "function" then
                    Say = Say();
                    spawnDialogueBox(Say, nil, Options);
                else
                    local _ = v92 == "table";
                end;

                u17 = Say;
                u19 = 1;
                u18 = nil;
                local v93 = resolveDialogueText(u17[1]);

                if not v93 then
                    print("no dialogue text for d ");
                    print(Say);
                    v93 = "nil";
                end;

                NPC.TextBox.TextScaled = false;
                NPC.TextBox.Text = v93;
                NPC.TextBox.TextScaled = not NPC.TextBox.TextFits;

                if Options then
                    u22 = Options;
                end;

                return;
            end;

            if v74 == "Finish" then
                local Say = v76.Finish.Say;
                local Options = v76.Options;
                local v94 = typeof(Say);

                if v94 == "function" then
                    Say = Say();
                    spawnDialogueBox(Say, nil, Options);
                else
                    local _ = v94 == "table";
                end;

                u17 = Say;
                u19 = 1;
                u18 = nil;
                local v95 = resolveDialogueText(u17[1]);

                if not v95 then
                    print("no dialogue text for d ");
                    print(Say);
                    v95 = "nil";
                end;

                NPC.TextBox.TextScaled = false;
                NPC.TextBox.Text = v95;
                NPC.TextBox.TextScaled = not NPC.TextBox.TextFits;

                if Options then
                    u22 = Options;
                end;

                return;
            end;
        else
            warn("in dialogue");
            local Ongoing = v76.Ongoing;

            if Ongoing.ActionTag then
                u23 = Ongoing.ActionTag;
            end;

            spawnDialogueBox(v76.Ongoing.Say, v76.Ongoing.OnComplete and {
                Action = v76.Ongoing.OnComplete
            } or nil);
        end;

        return;
    end;

    if v74 == "Unready" then
        local Say = v76.Unready.Say;
        local v96 = typeof(Say);

        if v96 == "function" then
            Say = Say();
            spawnDialogueBox(Say, nil, nil);
        else
            local _ = v96 == "table";
        end;

        u17 = Say;
        u19 = 1;
        u18 = nil;
        local v97 = resolveDialogueText(u17[1]);

        if not v97 then
            print("no dialogue text for d ");
            print(Say);
            v97 = "nil";
        end;

        NPC.TextBox.TextScaled = false;
        NPC.TextBox.Text = v97;
        NPC.TextBox.TextScaled = not NPC.TextBox.TextFits;

        return;
    end;

    if v74 == "Start" then
        spawnDialogueBox(v76.Start.Say, {
            GiveQuestFromPool = v76.QuestPool
        });

        return;
    end;

    if v74 == "Ongoing" then
        local Say = v76.Ongoing.Say;
        local v98 = typeof(Say);

        if v98 == "function" then
            Say = Say();
            spawnDialogueBox(Say, nil, nil);
        else
            local _ = v98 == "table";
        end;

        u17 = Say;
        u19 = 1;
        u18 = nil;
        local v99 = resolveDialogueText(u17[1]);

        if not v99 then
            print("no dialogue text for d ");
            print(Say);
            v99 = "nil";
        end;

        NPC.TextBox.TextScaled = false;
        NPC.TextBox.Text = v99;
        NPC.TextBox.TextScaled = not NPC.TextBox.TextFits;

        return;
    end;

    if v74 ~= "Cooldown" then
        spawnDialogueBox(v76.Finish.Say, {
            CompleteQuestFromPool = v76.QuestPool
        });

        return;
    end;

    local Say = v76.Cooldown.Say;
    local v100 = typeof(Say);

    if v100 == "function" then
        Say = Say();
        spawnDialogueBox(Say, nil, nil);
    else
        local _ = v100 == "table";
    end;

    u17 = Say;
    u19 = 1;
    u18 = nil;
    local v101 = resolveDialogueText(u17[1]);

    if not v101 then
        print("no dialogue text for d ");
        print(Say);
        v101 = "nil";
    end;

    NPC.TextBox.TextScaled = false;
    NPC.TextBox.Text = v101;
    NPC.TextBox.TextScaled = not NPC.TextBox.TextFits;
end;

u64 = updateMenu;
local u102 = false;

function Init.OnInvoke(p103, p104) -- Line: 1138
    -- upvalues: LocalPlayer (ref), u15 (ref), u13 (ref), u14 (ref), NPCs (copy), NameTag (copy), Translate (copy), u28 (ref), CameraTools (copy), u16 (ref), ActivateButton (copy), u22 (ref), u21 (ref), u23 (ref), NPC (copy), GuiService (copy), u2 (ref), updateMenu (copy), u7 (ref), u102 (ref), ScreenInfo (copy), UserInputService (copy), textBoxClick (copy)
    LocalPlayer = p103;
    u15 = script.ActiveNPC.Value;

    if u15 == nil then
        return "Default";
    end;

    u13 = u15.NPC.Value;
    u14 = NPCs.Get(u13);

    if u14.DisplayName then
        NameTag.Text = Translate(u14.DisplayName);
    else
        NameTag.Text = Translate(u13);
    end;

    u28 = CameraTools.GetActiveCFrame();
    local Platform = u15.Platform;
    u16 = false;
    CameraTools.CFrame = CFrame.new(Platform.CamPos.WorldPosition, Platform.CamTarget.WorldPosition);
    CameraTools.CameraType = "Scriptable";
    ActivateButton.Visible = false;
    ActivateButton.ForceInvisible.Value = true;
    u22 = nil;
    u21 = false;
    u23 = nil;

    if NPC.OptionFrame.Visible then
        NPC.OptionFrame.Visible = false;
        GuiService:RemoveSelectionGroup("NPCDialogueOptions");
        GuiService.GuiNavigationEnabled = false;
        GuiService.SelectedObject = nil;
    end;

    u2 = {};
    updateMenu();
    NPC.Visible = true;

    if u7 then
        NPC.Visible = false;
    end;

    if not u102 then
        u102 = true;
        ScreenInfo.ResizeGui(NPC);
    end;

    local _ = NPC.NameTag.Size;
    require(game.ReplicatedStorage.LocalCameraTools).DisablePlayerMovement();
    local Active = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();

    if Active then
        Active:Hide();
    end;

    if UserInputService.GamepadEnabled then
        game:GetService("ContextActionService"):BindAction("NPCDialogueGamepadAdvance", function(p105, p106, p107) -- Line: 1215
            -- upvalues: NPC (ref), textBoxClick (ref)
            if p106 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            if not NPC.Visible then
                return Enum.ContextActionResult.Pass;
            end;

            textBoxClick();
        end, false, Enum.KeyCode.ButtonX, Enum.KeyCode.ButtonB, Enum.KeyCode.ButtonA);
    end;
end;

local u108 = 0;

function Update.OnInvoke(p109, p110) -- Line: 1237
    -- upvalues: u27 (ref), NPC (copy), u10 (ref), u108 (ref), updateOptionText (copy), u15 (ref), u16 (ref), closeReset (copy)
    local os_clock_ret = os.clock();

    if u27 and u27 <= os_clock_ret then
        u27 = nil;
        NPC.CommandTag.Text = u10;
    end;

    if os_clock_ret - u108 > 0.25 then
        u108 = os_clock_ret;
        updateOptionText();
    end;

    if u15 and (u15:FindFirstChild("Available") and not u15.Available.Value) then
        u16 = true;
    end;

    if u16 then
        script.ActiveNPC.Value = nil;
        closeReset();

        return "Default";
    end;
end;

function script.IncrementDialogue.OnInvoke(p111, p112, p113) -- Line: 1275
    -- upvalues: makeIncomingText (copy), incrementDialogue (copy)
    if p113 then
        makeIncomingText(p113);
    end;

    incrementDialogue();
end;

function script.Close.OnInvoke(p114, p115) -- Line: 1287
    -- upvalues: u22 (ref), u21 (ref), u23 (ref), NPC (copy), GuiService (copy), ActivateButton (copy), u28 (ref), CameraTools (copy), UserInputService (copy)
    u22 = nil;
    u21 = false;
    u23 = nil;

    if NPC.OptionFrame.Visible then
        NPC.OptionFrame.Visible = false;
        GuiService:RemoveSelectionGroup("NPCDialogueOptions");
        GuiService.GuiNavigationEnabled = false;
        GuiService.SelectedObject = nil;
    end;

    NPC.Visible = false;
    require(game.ReplicatedStorage.LocalCameraTools).EnablePlayerMovement();
    ActivateButton.Visible = true;
    ActivateButton.ForceInvisible.Value = false;

    if u28 then
        CameraTools.GetActiveCamera().CFrame = u28;
    end;

    local Active = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();

    if Active then
        Active:Reveal();
    end;

    if UserInputService.GamepadEnabled then
        game:GetService("ContextActionService"):UnbindAction("NPCDialogueGamepadAdvance");
    end;
end;