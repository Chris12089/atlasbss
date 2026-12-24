-- Decompiled with Potassium's decompiler.

local u1 = {};
local XmasOrnamentTypes = require(game.ReplicatedStorage.XmasOrnamentTypes);
local Value = game.ReplicatedFirst.IsBeesmas.Value;
local u2 = nil;
local u3 = false;
local u4 = nil;

function u1.Init() -- Line: 20
    -- upvalues: u3 (ref), u2 (ref), u4 (ref)
    if u3 then
        return;
    end;

    u3 = true;
    u2 = script.TreePointer.Value;
    u4 = {};

    if not u2 then
        return;
    end;

    local WorldPosition = u2:WaitForChild("AttachCenter").WorldPosition;
    local _ = (u2:WaitForChild("AttachFront").WorldPosition - WorldPosition).Unit;

    for i = 1, 17 do
        local v5 = u2:FindFirstChild("Slot" .. i);

        if not v5 then
            error("no slot attach " .. i .. " for tree");
        end;

        local v6 = {};
        local WorldPosition2 = v5.WorldPosition;
        local v7 = WorldPosition2 - WorldPosition;
        local v8 = WorldPosition2 + Vector3.new(v7.X, 0, v7.Z).Unit * 12;
        v6.SlotCFrame = CFrame.new(WorldPosition2, v8);
        v6.CamCFrame = CFrame.new(v8, WorldPosition2);
        u4[i] = v6;
        local _ = i;
    end;
end;

u1.Init();

function u1.GetTree() -- Line: 71
    -- upvalues: u1 (copy), u2 (ref)
    u1.Init();

    return u2;
end;

function u1.GetSlots() -- Line: 80
    -- upvalues: u1 (copy), u4 (ref)
    u1.Init();

    return u4;
end;

function u1.PlaceModelAtSlot(p9, p10) -- Line: 103
    -- upvalues: u4 (ref), u2 (ref)
    local v11 = u4[p10];
    p9:SetPrimaryPartCFrame(v11.SlotCFrame);
    p9.Parent = u2;
    v11.Model = p9;
end;

function u1.RemoveModelAtSlot(p12, p13) -- Line: 115
    -- upvalues: u4 (ref)
    local v14 = u4[p13];

    if v14.Model then
        v14.Model:Destroy();
        v14.Model = nil;
    end;
end;

local u15 = {};

function u1.FillOrnamentSlot(p16) -- Line: 128
    -- upvalues: u15 (copy), XmasOrnamentTypes (copy), u1 (copy)
    if u15[p16] then
        return;
    end;

    u15[p16] = true;
    local v17 = script.DefaultOrnament:Clone();
    local BySlotIndex = XmasOrnamentTypes.GetBySlotIndex(p16);

    if BySlotIndex.Icon then
        v17.Part.Decal.Texture = BySlotIndex.Icon;
    end;

    u1.PlaceModelAtSlot(v17, p16);
end;

require(game.ReplicatedStorage.BitFlags);
local StatReqs = require(game.ReplicatedStorage.StatReqs);

function u1.StatsHasOrnament(p18, p19) -- Line: 160
    -- upvalues: XmasOrnamentTypes (copy), StatReqs (copy)
    if not p18 then
        return false;
    end;

    local v20 = {
        Type = "Have Flags",
        Flags = { XmasOrnamentTypes.GetByName(p19).Source .. "Xmas2026" }
    };

    return StatReqs.Check(p18, v20);
end;

function u1.GiveStatsOrnament(p21, p22) -- Line: 207
    if p21 then
        return p21.Ornaments;
    end;
end;

function u1.StatsRemoveAllOrnaments(p23) -- Line: 234
    if not p23 then
        return;
    end;

    p23.Ornaments = 0;
end;

function u1.CountStatsOrnaments(p24) -- Line: 244
    -- upvalues: XmasOrnamentTypes (copy), u1 (copy)
    local Types = XmasOrnamentTypes.GetTypes();
    local v25 = 0;

    for i, _ in pairs(Types) do
        if u1.StatsHasOrnament(p24, i) then
            v25 = v25 + 1;
        end;
    end;

    return v25;
end;

function u1.LocalPlayerHasOrnament(p26) -- Line: 280
    -- upvalues: u1 (copy)
    local v27 = require(game.ReplicatedStorage.ClientStatCache):Get();

    return u1.StatsHasOrnament(v27, p26);
end;

function u1.LocalCreateActiveOrnamentModels() -- Line: 288
    -- upvalues: Value (copy), XmasOrnamentTypes (copy), u1 (copy)
    if require(game.ReplicatedFirst.PlaceInfo).PlaceType ~= "Main" then
        return;
    end;

    if not Value then
        return;
    end;

    local Types = XmasOrnamentTypes.GetTypes();

    for i, v in pairs(Types) do
        if u1.LocalPlayerHasOrnament(i) then
            u1.FillOrnamentSlot(v.Slot);
        end;
    end;
end;

function u1.LocalInit() -- Line: 325
    -- upvalues: u1 (copy)
    u1.LocalCreateActiveOrnamentModels();
    u1.RemoveOpenedPresentLids();
end;

local u28 = { "Blinking", "Confectionery", "Crafty", "Festive5", "Intimidating", "Mondo7", "Mythic5", "Playful", "Restful", "Ruby", "Shiny", "Stellar", "Ticket" };

function u1.RemoveOpenedPresentLids() -- Line: 346
    -- upvalues: u28 (copy)
    local v29 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local StatReqs2 = require(game.ReplicatedStorage.StatReqs);
    local Toys = game.Workspace.Toys;

    for _, v in ipairs(u28) do
        local v30 = Toys:FindFirstChild(v .. " Gift Box");

        if v30 then
            local HideRequirements = require(v30:FindFirstChild("HideRequirements"));

            if StatReqs2.Check(v29, HideRequirements) then
                local Lid = v30.Present:FindFirstChild("Lid");

                if Lid then
                    Lid:Destroy();
                end;
            end;
        end;
    end;
end;

function u1.LocalQuestCompleteAnimation(p31) -- Line: 388
    -- upvalues: XmasOrnamentTypes (copy)
    local ByName = XmasOrnamentTypes.GetByName(p31);

    if not ByName then
        return;
    end;

    game.ReplicatedStorage.NPCs.IgnoreNPCs.Value = true;
    print("ignore npcs: ", game.ReplicatedStorage.NPCs.IgnoreNPCs.Value);
    require(game.ReplicatedStorage.Activatables).HideButton();
    task.spawn(function() -- Line: 405
        -- upvalues: ByName (copy)
        task.wait(1);
        local LocalCameraTools = require(game.ReplicatedStorage.LocalCameraTools);
        local ActiveCamState = LocalCameraTools.GetActiveCamState();
        require(game.ReplicatedStorage.Activatables);

        if ActiveCamState ~= "XmasTreeCutscene" then
            local LocalPlayer = game:GetService("Players").LocalPlayer;

            if not LocalPlayer then
                return nil;
            end;

            LocalPlayer.PlayerGui.Camera.Controllers.XmasTreeCutscene.ActiveSlot.Value = ByName.Slot;
            LocalCameraTools.SetActiveCamState("XmasTreeCutscene");
        end;

        game.ReplicatedStorage.NPCs.IgnoreNPCs.Value = false;
        print("ignore npcs: ", game.ReplicatedStorage.NPCs.IgnoreNPCs.Value);
    end);
end;

return u1;