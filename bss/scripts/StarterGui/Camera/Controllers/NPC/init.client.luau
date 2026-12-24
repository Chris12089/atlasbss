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
local Init = script:WaitForChild("Init");
local Update = script:WaitForChild("Update");
script:WaitForChild("Close");
local LocalPlayer = game:GetService("Players").LocalPlayer;
local ScreenGui = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui");
local ActivateButton = ScreenGui:WaitForChild("ActivateButton");
local NPC = ScreenGui:WaitForChild("NPC");
local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local u6;

if GuiService:IsTenFootInterface() then
    NPC.GamepadButtonIcon.Image = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonX);
    NPC.GamepadButtonIcon.Visible = true;
    u6 = "Press to continue";
else
    u6 = UserInputService.TouchEnabled and "Tap to continue" or "Click to continue";
end;

NPC.CommandTag.Text = u6;
local u7 = {};
table.insert(u7, NPC.OptionFrame:FindFirstChild("Option" .. 1));
table.insert(u7, NPC.OptionFrame:FindFirstChild("Option" .. 2));
table.insert(u7, NPC.OptionFrame:FindFirstChild("Option" .. 3));
local u8 = 0;
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local NameTag = NPC:WaitForChild("NameTag");
LocalPlayer:WaitForChild("PlayerScripts");
local u9 = nil;
local u10 = nil;
local u11 = nil;
local u12 = false;
local u13 = nil;
local u14 = nil;
local u15 = nil;
local u16 = nil;
local u17 = false;
local u18 = nil;
local u19 = nil;
local u20 = nil;
local u21 = false;
local u22 = nil;
local u23 = 0;
local u24 = nil;

local function registerCutscene(u25, p26) -- Line: 129
    -- upvalues: u20 (ref)
    if u20 then
        u20:Destroy();
    end;

    u20 = u25;

    if u25 then
        u25:DoOnComplete(function() -- Line: 149
            -- upvalues: u20 (ref), u25 (copy)
            if u20 ~= u25 then
                return;
            end;

            u20 = nil;
        end);
    end;
end;

local function delayPresses(p27) -- Line: 165
    -- upvalues: u23 (ref), NPC (copy)
    if not p27 or p27 <= 0 then
        return;
    end;

    u23 = os.clock() + p27;
    NPC.CommandTag.Text = "";
end;

local function clearOptions() -- Line: 192
    -- upvalues: u18 (ref), u17 (ref), u19 (ref), NPC (copy), GuiService (copy)
    u18 = nil;
    u17 = false;
    u19 = nil;

    if NPC.OptionFrame.Visible then
        NPC.OptionFrame.Visible = false;
        GuiService:RemoveSelectionGroup("NPCDialogueOptions");
        GuiService.GuiNavigationEnabled = false;
        GuiService.SelectedObject = nil;
    end;
end;

local function closeReset() -- Line: 210
    -- upvalues: u18 (ref), u17 (ref), u19 (ref), NPC (copy), GuiService (copy), u13 (ref), u14 (ref), u15 (ref), u16 (ref), u11 (ref), u10 (ref), u9 (ref), u22 (ref), CameraTools (copy), u20 (ref), u6 (ref), u21 (ref)
    u18 = nil;
    u17 = false;
    u19 = nil;

    if NPC.OptionFrame.Visible then
        NPC.OptionFrame.Visible = false;
        GuiService:RemoveSelectionGroup("NPCDialogueOptions");
        GuiService.GuiNavigationEnabled = false;
        GuiService.SelectedObject = nil;
    end;

    u13 = nil;
    u14 = nil;
    u15 = nil;
    u17 = false;
    u16 = nil;
    u18 = nil;
    u19 = nil;
    u11 = nil;
    u10 = nil;
    u9 = nil;
    u22 = nil;
    CameraTools.CFrame = nil;

    if u20 then
        u20:Destroy();
        u20 = nil;
        NPC.CommandTag.Text = u6;
    end;

    if u21 then
        u21 = false;
        NPC.CommandTag.Text = u6;
    end;
end;

local function forceLeave() -- Line: 244
    -- upvalues: u12 (ref)
    u12 = true;
end;

local function makeIncomingText(p28) -- Line: 252
    -- upvalues: u16 (ref)
    u16 = {
        Index = 1
    };

    if type(p28) == "string" then
        u16.Text = { p28 };
    else
        u16.Text = p28;
    end;

    function u16.Get() -- Line: 265
        -- upvalues: u16 (ref)
        if u16.Index > #u16.Text then
            return nil;
        end;

        local v29 = u16.Text[u16.Index];
        u16.Index = u16.Index + 1;

        return v29;
    end;
end;

local function resolveDialogueText(p30) -- Line: 284
    -- upvalues: resolveDialogueText (copy), u20 (ref), u23 (ref), NPC (copy), ClientStatCache (copy), u3 (ref)
    if not p30 then
        return nil;
    end;

    if typeof(p30) == "function" then
        p30 = p30();
        resolveDialogueText(p30);

        if not p30 then
            return nil;
        end;
    end;

    if typeof(p30) == "string" then
        return p30;
    end;

    if p30.Cutscene then
        local u31, _ = p30.Cutscene();

        if u20 then
            u20:Destroy();
        end;

        u20 = u31;

        if u31 then
            u31:DoOnComplete(function() -- Line: 149
                -- upvalues: u20 (ref), u31 (copy)
                if u20 ~= u31 then
                    return;
                end;

                u20 = nil;
            end);
        end;
    end;

    if p30.EndCutscene then
        if u20 then
            u20:Destroy();
        end;

        u20 = nil;
    end;

    if p30.Action then
        p30.Action();
    end;

    if p30.DelayPresses then
        local DelayPresses = p30.DelayPresses;

        if DelayPresses and DelayPresses > 0 then
            u23 = os.clock() + DelayPresses;
            NPC.CommandTag.Text = "";
        end;
    end;

    if not p30.IfHasMet then
        if p30.IfHasQuest then
            if require(game.ReplicatedStorage.Quests):ActivatedQuests(p30.IfHasQuest.Quest, ClientStatCache:Get()) then
                return resolveDialogueText(p30.IfHasQuest.Say);
            end;

            return resolveDialogueText(p30.Otherwise);
        end;

        if p30.Text then
            return resolveDialogueText(p30.Text);
        end;

        return nil;
    end;

    local v32 = ClientStatCache:Get().NPCs[p30.IfHasMet.NPC] ~= nil;
    local v33;

    if u3 then
        local HasMet = u3.HasMet;
        local v34 = ClientStatCache:Get();
        local v35;
        v35, v33 = pcall(HasMet, v34, p30.IfHasMet.NPC);

        if v35 then
            if type(v33) ~= "boolean" then
                v33 = v32;
            end;
        else
            v33 = v32;
        end;
    else
        v33 = v32;
    end;

    if v33 then
        return resolveDialogueText(p30.IfHasMet.Say);
    end;

    return resolveDialogueText(p30.Otherwise);
end;

local function updateOptionText() -- Line: 360
    -- upvalues: u18 (ref), ClientStatCache (copy), StatReqs (copy), u7 (copy), resolveDialogueText (copy)
    if not u18 then
        return;
    end;

    for i, v in ipairs(u18) do
        local v36 = ClientStatCache:Get();
        local v37 = not v.Requirements or StatReqs.Check(v36, v.Requirements);
        local v38 = u7[i];

        if v37 then
            v38.TextTransparency = 0;
            v38.AutoButtonColor = true;
        else
            v38.TextTransparency = 0.65;
            v38.AutoButtonColor = false;
        end;

        v38.Visible = true;
        v38.Text = "   • " .. resolveDialogueText(v.Text);
    end;

    if #u18 < 3 then
        for i = #u18 + 1, 3 do
            u7[i].Visible = false;
            local _ = i;
        end;
    end;
end;

local function finishDialogue() -- Line: 404
    -- upvalues: u18 (ref), NPC (copy), updateOptionText (copy), u8 (ref), u7 (copy), u12 (ref), u3 (ref), u10 (ref), ClientStatCache (copy), u22 (ref), u4 (ref), u5 (ref), Events (copy), u9 (ref), u19 (ref), u14 (ref), u13 (ref), u15 (ref)
    if u18 then
        local Visible = NPC.OptionFrame.Visible;
        NPC.OptionFrame.Visible = true;
        updateOptionText();

        if not Visible then
            u8 = os.clock();

            if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
                game.GamepadService:DisableGamepadCursor();
                local GuiService2 = game:GetService("GuiService");
                GuiService2.GuiNavigationEnabled = true;
                GuiService2:AddSelectionTuple("NPCDialogueOptions", unpack(u7));
                GuiService2.SelectedObject = u7[1];
            end;
        end;

        u12 = false;

        return;
    end;

    if u3 and u10 then
        pcall(function() -- Line: 454
            -- upvalues: ClientStatCache (ref), u3 (ref), u22 (ref), u10 (ref), u4 (ref), u5 (ref), Events (ref), u9 (ref)
            local v39 = ClientStatCache:Get();

            if u3.IsOn(v39) ~= true then
                return;
            end;

            local v40 = u22 or u10.Events[u4];

            if not v40 then
                return;
            end;

            local v41 = u3.IdOf(u10, v40);

            if not v41 then
                return;
            end;

            local v42 = u22 and "" or (u5 or "");
            u3.Finish(u10, v39, v41, v42);
            Events.ClientCall("NPCTalkFinished", u9, v41, v42);
        end);
    end;

    if u19 then
        Events.ClientCall("SelectNPCOption", u19);
        u19 = nil;
    end;

    if u14 ~= nil then
        if u14.GiveQuest then
            Events.ClientCall("GiveQuest", u14.GiveQuest);
        elseif u14.GiveQuestFromPool then
            Events.ClientCall("GiveQuestFromPool", u14.GiveQuestFromPool);
        elseif u14.CompleteQuestFromPool then
            Events.ClientCall("CompleteQuestFromPool", u14.CompleteQuestFromPool);
        elseif u14.CompleteQuest then
            Events.ClientCall("CompleteQuest", u14.CompleteQuest);
        elseif u14.Action then
            u14.Action();
        end;
    end;

    u12 = true;
    u13 = nil;
    u15 = nil;
end;

local function incrementDialogue() -- Line: 523
    -- upvalues: u12 (ref), u15 (ref), u13 (ref), u16 (ref), finishDialogue (copy), resolveDialogueText (copy), NPC (copy), incrementDialogue (copy)
    if u12 then
        return;
    end;

    if u15 == nil then
        return;
    end;

    if u13 == nil then
        return;
    end;

    local v43;

    if u16 then
        v43 = u16.Get();

        if not v43 then
            u16 = nil;
        end;
    else
        v43 = nil;
    end;

    if not v43 then
        u15 = u15 + 1;

        if u15 > #u13 then
            return finishDialogue();
        end;

        v43 = u13[u15];
    end;

    local v44 = resolveDialogueText(v43);

    if not v44 then
        incrementDialogue();

        return;
    end;

    if v44 == "#Invisible" then
        NPC.Visible = false;

        return;
    end;

    NPC.Visible = true;
    local TextBox = NPC:WaitForChild("TextBox");
    TextBox.TextScaled = false;
    TextBox.Text = v44;
    TextBox.TextScaled = not TextBox.TextFits;
end;

local u45 = nil;
local u46 = nil;
local u47 = 0;

local function textBoxClick(p48) -- Line: 609
    -- upvalues: u21 (ref), u23 (ref), u47 (ref), u45 (ref), NPC (copy), u46 (ref), incrementDialogue (copy)
    if u21 then
        return;
    end;

    if u23 and os.clock() < u23 then
        return;
    end;

    local os_clock_ret = os.clock();

    if os_clock_ret - u47 < 0.05 then
        return;
    end;

    u47 = os_clock_ret;

    if not u45 then
        u45 = NPC.Position;
        u46 = u45 + UDim2.new(0, 0, 0, NPC.Size.Y.Offset * 0.065);
    end;

    incrementDialogue();
    NPC.Position = u46;
    NPC:TweenPosition(u45, Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.12);
end;

NPC:WaitForChild("ButtonOverlay").MouseButton1Click:Connect(function(p49) -- Line: 634
    -- upvalues: textBoxClick (copy)
    textBoxClick(p49);
end);

local function spawnDialogueBox(p50, p51, p52) -- Line: 697
    -- upvalues: spawnDialogueBox (copy), u13 (ref), u15 (ref), u14 (ref), resolveDialogueText (copy), NPC (copy), u18 (ref)
    local v53 = typeof(p50);

    if v53 == "function" then
        p50 = p50();
        spawnDialogueBox(p50, p51, p52);
    else
        local _ = v53 == "table";
    end;

    u13 = p50;
    u15 = 1;
    u14 = p51;
    local v54 = resolveDialogueText(u13[1]);

    if not v54 then
        print("no dialogue text for d ");
        print(p50);
        v54 = "nil";
    end;

    NPC.TextBox.TextScaled = false;
    NPC.TextBox.Text = v54;
    NPC.TextBox.TextScaled = not NPC.TextBox.TextFits;

    if p52 then
        u18 = p52;
    end;
end;

local u55 = nil;

local function selectOption(p56) -- Line: 749
    -- upvalues: u18 (ref), ClientStatCache (copy), StatReqs (copy), u19 (ref), u17 (ref), NPC (copy), GuiService (copy), spawnDialogueBox (copy), u55 (ref), u22 (ref)
    if u18 == nil then
        return;
    end;

    local v57 = u18[p56];

    if not v57 then
        return;
    end;

    if v57.Requirements then
        local v58 = ClientStatCache:Get();

        if not StatReqs.Check(v58, v57.Requirements) then
            return;
        end;
    end;

    if v57.SafeSelectionText and not require(game.ReplicatedStorage.Gui.QuestionBox).Ask(v57.SafeSelectionText) then
        return;
    end;

    u19 = v57.ActionTag;
    u17 = false;
    u18 = nil;

    if NPC.OptionFrame.Visible then
        NPC.OptionFrame.Visible = false;
        GuiService:RemoveSelectionGroup("NPCDialogueOptions");
        GuiService.GuiNavigationEnabled = false;
        GuiService.SelectedObject = nil;
    end;

    if v57.Response then
        spawnDialogueBox(v57.Response.Say);

        return;
    end;

    u55(false, u22);
end;

for i, v in ipairs(u7) do
    v.MouseButton1Click:Connect(function(p59) -- Line: 816
        -- upvalues: u8 (ref), selectOption (copy), i (copy)
        if os.clock() - u8 < 0.2 then
            return;
        end;

        selectOption(i);
    end);
end;

local function updateMenu(p60, p61) -- Line: 828
    -- upvalues: NPCs (copy), u9 (ref), u4 (ref), u5 (ref), u1 (ref), u2 (ref), u10 (ref), ClientStatCache (copy), u22 (ref), u19 (ref), spawnDialogueBox (copy)
    local v62, v63 = NPCs.ResolveEventPhase(u9);
    u4 = v62;
    u5 = v63;

    if u1 and u1.TREE_ENABLED then
        if p61 then
            u2[p61] = true;
        end;

        local Pick = u1.Pick;
        local v64 = ClientStatCache:Get();
        local success, result = pcall(Pick, u10, v64, v62, v63, u2);

        if success and result then
            u22 = result.OverrideEvent;

            if result.ActionTag then
                u19 = result.ActionTag;
            end;

            spawnDialogueBox(result.Say, result.OnComplete, result.Options);

            return;
        end;
    end;

    local v65 = u10.Events[v62];
    local Type = v65.Type;
    local v66, v67 = NPCs.ResolveOverrideEvent(u9, p61);

    if v63 == "Finish" then
        local v68;

        if v66 then
            v68 = v66.Type == "Dialogue";
        else
            v68 = v66;
        end;

        if not v68 then
            if Type == "Single Quest" then
                u22 = nil;
                spawnDialogueBox(v65.Finish.Say, {
                    CompleteQuest = v65.Quest
                });

                return;
            end;

            if Type == "Repeat Quest" then
                u22 = nil;
                spawnDialogueBox(v65.Finish.Say, {
                    CompleteQuestFromPool = v65.QuestPool
                });

                return;
            end;
        end;
    end;

    if not p60 and v66 then
        if v66.Type ~= "Single Quest" then
            local Start = v66.Start;

            if Start.ActionTag then
                u19 = Start.ActionTag;
            end;

            u22 = v66;
            spawnDialogueBox(Start.Say, nil, v66.Options);

            return;
        end;

        if v67 == "Start" then
            u22 = v66;
            spawnDialogueBox(v66.Start.Say, {
                GiveQuest = v66.Quest
            });

            return;
        end;

        if v67 ~= "Ongoing" then
            u22 = v66;
            spawnDialogueBox(v66.Finish.Say, {
                CompleteQuest = v66.Quest
            });

            return;
        end;

        if v66.Ongoing then
            u22 = v66;
            spawnDialogueBox(v66.Ongoing.Say);

            return;
        end;
    end;

    u22 = nil;

    if Type == "Single Quest" then
        if v63 == "Unready" then
            local Unready = v65.Unready;
            spawnDialogueBox((Unready == nil and {
                Say = { "Hmm..." }
            } or Unready).Say);

            return;
        end;

        if v63 == "Start" then
            spawnDialogueBox(v65.Start.Say, {
                GiveQuest = v65.Quest
            });

            return;
        end;

        if v63 == "Ongoing" then
            spawnDialogueBox(v65.Ongoing.Say);

            return;
        end;

        spawnDialogueBox(v65.Finish.Say, {
            CompleteQuest = v65.Quest
        });

        return;
    end;

    if Type ~= "Repeat Quest" then
        if Type == "Options" then
            if v63 == "Unready" then
                spawnDialogueBox(v65.Unready.Say);

                return;
            end;

            if v63 == "Start" then
                spawnDialogueBox(v65.Start.Say, nil, v65.Options);

                return;
            end;

            if v63 == "Ongoing" then
                spawnDialogueBox(v65.Ongoing.Say, nil, v65.Options);

                return;
            end;

            if v63 == "Finish" then
                spawnDialogueBox(v65.Finish.Say, nil, v65.Options);

                return;
            end;
        else
            warn("in dialogue");
            local Ongoing = v65.Ongoing;

            if Ongoing.ActionTag then
                u19 = Ongoing.ActionTag;
            end;

            spawnDialogueBox(v65.Ongoing.Say, v65.Ongoing.OnComplete and {
                Action = v65.Ongoing.OnComplete
            } or nil);
        end;

        return;
    end;

    if v63 == "Unready" then
        spawnDialogueBox(v65.Unready.Say);

        return;
    end;

    if v63 == "Start" then
        spawnDialogueBox(v65.Start.Say, {
            GiveQuestFromPool = v65.QuestPool
        });

        return;
    end;

    if v63 == "Ongoing" then
        spawnDialogueBox(v65.Ongoing.Say);

        return;
    end;

    if v63 == "Cooldown" then
        spawnDialogueBox(v65.Cooldown.Say);

        return;
    end;

    spawnDialogueBox(v65.Finish.Say, {
        CompleteQuestFromPool = v65.QuestPool
    });
end;

u55 = updateMenu;
local u69 = false;

function Init.OnInvoke(p70, p71) -- Line: 1068
    -- upvalues: LocalPlayer (ref), u11 (ref), u9 (ref), u10 (ref), NPCs (copy), NameTag (copy), Translate (copy), u24 (ref), CameraTools (copy), u12 (ref), ActivateButton (copy), u18 (ref), u17 (ref), u19 (ref), NPC (copy), GuiService (copy), u2 (ref), updateMenu (copy), u69 (ref), ScreenInfo (copy), UserInputService (copy), textBoxClick (copy)
    LocalPlayer = p70;
    u11 = script.ActiveNPC.Value;

    if u11 == nil then
        return "Default";
    end;

    u9 = u11.NPC.Value;
    u10 = NPCs.Get(u9);

    if u10.DisplayName then
        NameTag.Text = Translate(u10.DisplayName);
    else
        NameTag.Text = Translate(u9);
    end;

    u24 = CameraTools.GetActiveCFrame();
    local Platform = u11.Platform;
    u12 = false;
    CameraTools.CFrame = CFrame.new(Platform.CamPos.WorldPosition, Platform.CamTarget.WorldPosition);
    CameraTools.CameraType = "Scriptable";
    ActivateButton.Visible = false;
    ActivateButton.ForceInvisible.Value = true;
    u18 = nil;
    u17 = false;
    u19 = nil;

    if NPC.OptionFrame.Visible then
        NPC.OptionFrame.Visible = false;
        GuiService:RemoveSelectionGroup("NPCDialogueOptions");
        GuiService.GuiNavigationEnabled = false;
        GuiService.SelectedObject = nil;
    end;

    u2 = {};
    updateMenu();
    NPC.Visible = true;

    if not u69 then
        u69 = true;
        ScreenInfo.ResizeGui(NPC);
    end;

    local _ = NPC.NameTag.Size;
    require(game.ReplicatedStorage.LocalCameraTools).DisablePlayerMovement();
    local Active = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();

    if Active then
        Active:Hide();
    end;

    if UserInputService.GamepadEnabled then
        game:GetService("ContextActionService"):BindAction("NPCDialogueGamepadAdvance", function(p72, p73, p74) -- Line: 1142
            -- upvalues: NPC (ref), textBoxClick (ref)
            if p73 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            if not NPC.Visible then
                return Enum.ContextActionResult.Pass;
            end;

            textBoxClick();
        end, false, Enum.KeyCode.ButtonX, Enum.KeyCode.ButtonB, Enum.KeyCode.ButtonA);
    end;
end;

local u75 = 0;

function Update.OnInvoke(p76, p77) -- Line: 1164
    -- upvalues: u23 (ref), NPC (copy), u6 (ref), u75 (ref), updateOptionText (copy), u11 (ref), u12 (ref), u18 (ref), u17 (ref), u19 (ref), GuiService (copy), u13 (ref), u14 (ref), u15 (ref), u16 (ref), u10 (ref), u9 (ref), u22 (ref), CameraTools (copy), u20 (ref), u21 (ref)
    local os_clock_ret = os.clock();

    if u23 and u23 <= os_clock_ret then
        u23 = nil;
        NPC.CommandTag.Text = u6;
    end;

    if os_clock_ret - u75 > 0.25 then
        u75 = os_clock_ret;
        updateOptionText();
    end;

    if u11 and (u11:FindFirstChild("Available") and not u11.Available.Value) then
        u12 = true;
    end;

    if u12 then
        script.ActiveNPC.Value = nil;
        u18 = nil;
        u17 = false;
        u19 = nil;

        if NPC.OptionFrame.Visible then
            NPC.OptionFrame.Visible = false;
            GuiService:RemoveSelectionGroup("NPCDialogueOptions");
            GuiService.GuiNavigationEnabled = false;
            GuiService.SelectedObject = nil;
        end;

        u13 = nil;
        u14 = nil;
        u15 = nil;
        u17 = false;
        u16 = nil;
        u18 = nil;
        u19 = nil;
        u11 = nil;
        u10 = nil;
        u9 = nil;
        u22 = nil;
        CameraTools.CFrame = nil;

        if u20 then
            u20:Destroy();
            u20 = nil;
            NPC.CommandTag.Text = u6;
        end;

        if u21 then
            u21 = false;
            NPC.CommandTag.Text = u6;
        end;

        return "Default";
    end;
end;

function script.IncrementDialogue.OnInvoke(p78, p79, p80) -- Line: 1202
    -- upvalues: makeIncomingText (copy), incrementDialogue (copy)
    if p80 then
        makeIncomingText(p80);
    end;

    incrementDialogue();
end;

function script.Close.OnInvoke(p81, p82) -- Line: 1214
    -- upvalues: u18 (ref), u17 (ref), u19 (ref), NPC (copy), GuiService (copy), ActivateButton (copy), u24 (ref), CameraTools (copy), UserInputService (copy)
    u18 = nil;
    u17 = false;
    u19 = nil;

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

    if u24 then
        CameraTools.GetActiveCamera().CFrame = u24;
    end;

    local Active = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();

    if Active then
        Active:Reveal();
    end;

    if UserInputService.GamepadEnabled then
        game:GetService("ContextActionService"):UnbindAction("NPCDialogueGamepadAdvance");
    end;
end;