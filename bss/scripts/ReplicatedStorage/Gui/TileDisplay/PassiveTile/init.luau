-- Decompiled with Potassium's decompiler.

local u1 = {};
local Tiles = require(game.ReplicatedStorage.Gui.Tiles);
require(game.ReplicatedStorage.OsTime);
local PlayerAbilities = require(game.ReplicatedStorage.PlayerAbilities);
require(game.ReplicatedStorage.NumberCommas);
local OsTime = require(game.ReplicatedStorage.OsTime);
local TimeString = require(game.ReplicatedStorage.TimeString);
local u6 = {
    Update = function(p2, p3) -- Line: 20
        -- upvalues: PlayerAbilities (copy)
        p2.Progress = p3;
        local v4 = PlayerAbilities.Get(p2.Tag);

        if v4.Color then
            p2:SetBackgroundColor(v4.Color);
        end;

        if v4.IconColor then
            p2:SetIconColor(v4.IconColor);
        end;

        if v4.BackgroundTransparency then
            p2:SetBackgroundTransparency(v4.BackgroundTransparency);
        end;

        p2:SetText(p3[1]);
    end,

    Use = function(p5) -- Line: 47
        p5:PopUp();
        p5:SetText("");
    end
};

function u1.New(p7, p8, p9) -- Line: 56
    -- upvalues: PlayerAbilities (copy), Tiles (copy), u6 (copy)
    local u10 = PlayerAbilities.Get(p7);

    if not u10 then
        return nil;
    end;

    local u11 = Tiles.NewTile();

    for i, v in pairs(u6) do
        u11[i] = v;
    end;

    u11.Passive = p7;
    u11.Tag = p7;
    u11:Update(p8);

    if u10.HideTriggerCount then
        u11:SetText("");
    end;

    u11:SetMouseoverDesc(function() -- Line: 76
        -- upvalues: u11 (copy), u10 (copy)
        return "Passive: " .. u11.Passive .. "" .. "\n" .. (u10.Description or "n/a");
    end);

    if script:FindFirstChild(p7 .. " Icon") then
        u11:SetIconImage(script:FindFirstChild(p7 .. " Icon").Texture);
        u11:SetBackgroundTransparency(1);
    end;

    return u11;
end;

local function tileCooldownLoop(p12, p13, p14) -- Line: 110
    -- upvalues: OsTime (copy), TimeString (copy), PlayerAbilities (copy)
    if not p12.Obj then
        return;
    end;

    p12:SetIconTransparency(0.75);
    p12:SetTextColor(Color3.fromRGB(194, 96, 86));

    while p12.CooldownLoopId == p14 do
        local v15 = OsTime();

        if p13 <= v15 then
            break;
        end;

        p12:SetText(TimeString((math.max(0, p13 - v15))));
        task.wait(1);

        if not p12.Obj then
            return;
        end;
    end;

    if p12.CooldownLoopId == p14 then
        p12:SetIconTransparency(0);
        p12:SetTextColor(Color3.fromRGB(255, 255, 255));
        local v16 = PlayerAbilities.Get(p12.Passive);

        if v16 then
            if v16.HideTriggerCount then
                p12:SetText("");
            else
                p12:SetText("0");
            end;
        end;

        p12:PopUp();
    end;
end;

local function startTileCooldown(u17, u18) -- Line: 157
    -- upvalues: tileCooldownLoop (copy)
    local u19 = (u17.CooldownLoopId or 0) + 1;
    u17.CooldownLoopId = u19;
    task.spawn(function() -- Line: 165
        -- upvalues: tileCooldownLoop (ref), u17 (copy), u18 (copy), u19 (ref)
        task.wait();
        tileCooldownLoop(u17, u18, u19);
    end);
end;

function u1.RegisterListeners(p20, p21, u22) -- Line: 175
    -- upvalues: u1 (copy), OsTime (copy), tileCooldownLoop (copy), PlayerAbilities (copy)
    require(game.ReplicatedStorage.Events).ClientListen("PlayerAbilityEvent", function(p23) -- Line: 181
        -- upvalues: u22 (copy), u1 (ref), OsTime (ref), tileCooldownLoop (ref), PlayerAbilities (ref)
        for i, v in pairs(p23) do
            if v.Action == "Add" then
                if u22.TilesByTag[i] then
                    return;
                end;

                local u24 = u1.New(i, p23.Values or { 0 }, 0);

                if u24 then
                    u22:AddTile(u24);

                    if v.CooldownUntil and v.CooldownUntil > OsTime() then
                        local CooldownUntil = v.CooldownUntil;
                        local u25 = (u24.CooldownLoopId or 0) + 1;
                        u24.CooldownLoopId = u25;
                        task.spawn(function() -- Line: 165
                            -- upvalues: tileCooldownLoop (ref), u24 (copy), CooldownUntil (copy), u25 (ref)
                            task.wait();
                            tileCooldownLoop(u24, CooldownUntil, u25);
                        end);
                    end;
                end;
            elseif v.Action == "Remove" then
                local v26 = u22.TilesByTag[i];

                if not v26 then
                    return;
                end;

                v26:Destroy();
                u22:PackDown();
            elseif v.Action == "Update" then
                local v27 = u22.TilesByTag[i];

                if not v27 then
                    return;
                end;

                if PlayerAbilities.Get(v27.Passive).HideTriggerCount then
                    return;
                end;

                v27:SetText(v.Values[1]);
            elseif v.Action == "Use" then
                local u28 = u22.TilesByTag[i];

                if not u28 then
                    return;
                end;

                if not PlayerAbilities.Get(u28.Passive).HideTriggerCount then
                    u28:SetText("0");
                end;

                u28:PopUp();

                if v.CooldownUntil and v.CooldownUntil > OsTime() then
                    local CooldownUntil = v.CooldownUntil;
                    local u29 = (u28.CooldownLoopId or 0) + 1;
                    u28.CooldownLoopId = u29;
                    task.spawn(function() -- Line: 165
                        -- upvalues: tileCooldownLoop (ref), u28 (copy), CooldownUntil (copy), u29 (ref)
                        task.wait();
                        tileCooldownLoop(u28, CooldownUntil, u29);
                    end);
                end;
            end;
        end;
    end);
end;

return u1;