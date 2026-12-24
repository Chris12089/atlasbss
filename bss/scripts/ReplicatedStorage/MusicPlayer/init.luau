-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {};
local u3 = {};
local u4 = false;
local u5 = {};

if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
    script.Wax.Sound.Volume = 0;
    script.Wax.BaseVolume.Value = 0;
end;

local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local v6 = ClientStatCache:Get();

while v6 == nil do
    v6 = ClientStatCache:Get();
    task.wait();
end;

local u7 = 0;
local u8 = 0;
local u9 = 1;
local u10 = false;
local u11 = nil;

function u1.SetClientOverrideSong(p12) -- Line: 44
    -- upvalues: u11 (ref), u1 (copy)
    u11 = p12;
    u1.ForceUpdate();
end;

function u1.AddEventListeners() -- Line: 59
    -- upvalues: u1 (copy)
    require(game.ReplicatedStorage.Events).ClientListen("ClientMusicEvent", function(p13) -- Line: 63
        -- upvalues: u1 (ref)
        u1.SetClientOverrideSong(p13);
    end);
end;

function u1.AddSoundDampener(p14, p15, p16) -- Line: 69
    -- upvalues: u5 (ref)
    local v17 = {
        Part = p14,
        Radius = p15,
        Power = p16 or 0.5,
        Rad2 = p15 * p15,
        InvRad = 1 / p15
    };
    table.insert(u5, v17);

    return v17;
end;

function u1.UpdateSoundDampening() -- Line: 87
    -- upvalues: u5 (ref)
    if #u5 <= 0 then
        return 0;
    end;

    local CurrentCamera = game.Workspace.CurrentCamera;

    if not CurrentCamera then
        return 0;
    end;

    local Position = CurrentCamera.CFrame.Position;
    local v18 = 0;
    local v19 = {};

    for _, v in ipairs(u5) do
        if v.Part and v.Part.Parent then
            local v20 = v.Part.Position - Position;
            local v21 = v20:Dot(v20);

            if v21 <= v.Rad2 then
                local v22 = (1 - math.sqrt(v21) * v.InvRad) * v.Power;
                v18 = math.max(v22, v18);
            end;

            table.insert(v19, v);
        end;
    end;

    u5 = v19;

    return v18;
end;

function u1.SetMute(p23) -- Line: 141
    -- upvalues: u4 (ref)
    u4 = p23;
end;

function u1.GetMuted() -- Line: 157
    -- upvalues: u4 (ref)
    local v24 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v25;

    if v24.Settings == nil then
        v25 = false;
    else
        v25 = v24.Settings.MusicMuted == true;
    end;

    u4 = v25;

    return u4;
end;

local u26 = false;

for _, child in ipairs(script:GetChildren()) do
    local v27 = {};
    local v28, v29, v30;

    if child:FindFirstChild("Zones") then
        v28 = child;
        local v31 = (-1 / 0);
        local v32 = (1 / 0);
        local v33 = (1 / 0);
        local v34 = (1 / 0);
        local v35 = (-1 / 0);
        local v36 = (-1 / 0);

        for _, child2 in ipairs(child.Zones:GetChildren()) do
            local Position = child2.Position;
            local v37 = child2.Size * Vector3.new(0.5, 0.5, 0.5);
            local v38 = Position - v37;
            local v39 = Position + v37;

            if v38.X < v32 then
                v32 = v38.X;
            end;

            if v38.Y < v33 then
                v33 = v38.Y;
            end;

            if v38.Z < v34 then
                v34 = v38.Z;
            end;

            if v35 < v39.X then
                v35 = v39.X;
            end;

            if v36 < v39.Y then
                v36 = v39.Y;
            end;

            if v31 < v39.Z then
                v31 = v39.Z;
            end;

            table.insert(v27, { v38, v39 });
        end;

        v29 = Vector3.new(v32, v33, v34);
        v30 = Vector3.new(v35, v36, v31);
    else
        v28 = child;
        v29 = nil;
        v30 = nil;
    end;

    local v40 = v28:FindFirstChild("Event") ~= nil;
    local v41 = v28:FindFirstChild("Silent") ~= nil;
    local v42 = {
        StopTime = nil,
        StartTime = nil,
        NoFadeIn = true,
        Action = "Stopped",
        LastAction = "Stopped",
        Activated = nil,
        AbruptStart = nil,
        AbruptEnd = nil,
        ImmediateStart = nil,
        ImmediateEnd = nil,
        Priority = 1,
        Name = v28.Name,
        Sound = v28.Sound,
        Volume = v28:FindFirstChild("BaseVolume").Value,
        Zones = v27,
        BoundingZoneMin = v29,
        BoundingZoneMax = v30,
        Silent = v41,
        Event = v40
    };
    v42.Sound.Playing = false;
    v42.Sound.Volume = 0;

    if v28:FindFirstChild("Priority") then
        v42.Priority = v28.Priority.Value;
    end;

    if v28:FindFirstChild("AbruptStart") then
        v42.AbruptStart = v28.AbruptStart.Value;
    end;

    if v28:FindFirstChild("AbruptEnd") then
        v42.AbruptEnd = v28.AbruptEnd.Value;
    end;

    if v28:FindFirstChild("ImmediateStart") then
        v42.ImmediateStart = v28.ImmediateStart.Value;
    end;

    if v28:FindFirstChild("ImmediateEnd") then
        v42.ImmediateEnd = v28.ImmediateEnd.Value;
    end;

    if v28:FindFirstChild("PlayOnce") then
        v42.PlayOnce = v28.PlayOnce.Value;
    end;

    table.insert(u2, v42);
    u3[v42.Name] = v42;
end;

local Players = game:GetService("Players");

local function checkZone() -- Line: 253
    -- upvalues: Players (copy), u2 (copy), u10 (ref)
    local LocalPlayer = Players.LocalPlayer;

    if not LocalPlayer then
        return nil;
    end;

    local Character = LocalPlayer.Character;

    if not Character then
        return nil;
    end;

    if not Character.PrimaryPart then
        return nil;
    end;

    local PrimaryPartCFrame = Character:GetPrimaryPartCFrame();

    if not PrimaryPartCFrame then
        return nil;
    end;

    local p = PrimaryPartCFrame.p;
    local X = p.X;
    local Y = p.Y;
    local Z = p.Z;
    local v43 = 0;
    local v44 = nil;

    for _, v in pairs(u2) do
        local v45 = false;
        local v46;

        if v.Silent then
            v45 = u10;
            v46 = v;
        elseif v.Event then
            v45 = game.Workspace.EventSong.Value == v.Name;
            v46 = v;
        else
            local BoundingZoneMin = v.BoundingZoneMin;
            local BoundingZoneMax = v.BoundingZoneMax;

            if BoundingZoneMin.X <= X and (BoundingZoneMin.Y <= Y and (BoundingZoneMin.Z <= Z and (X <= BoundingZoneMax.X and (Y <= BoundingZoneMax.Y and Z < BoundingZoneMax.Z)))) then
                v46 = v;

                for _, v2 in ipairs(v.Zones) do
                    if v2[1].X < X and (v2[1].Y < Y and (v2[1].Z < Z and (X < v2[2].X and (Y < v2[2].Y and Z < v2[2].Z)))) then
                        v45 = true;
                        break;
                    end;
                end;
            else
                v46 = v;
            end;
        end;

        if v45 and v43 < v46.Priority then
            v43 = v46.Priority;
            v44 = v46;
        end;
    end;

    return v44;
end;

local u47 = nil;

local function selectSong() -- Line: 362
    -- upvalues: u11 (ref), u3 (copy), u47 (ref), checkZone (copy)
    local v48;

    if u11 then
        v48 = u3[u11];

        if v48 == u47 then
            v48 = nil;
        end;
    else
        v48 = checkZone();
    end;

    if v48 then
        if u47 then
            if u47.ImmediateEnd or v48.ImmediateStart then
                u47.Action = "Stopped";
            else
                u47.Action = "FadeOut";
                u47.FadeOutTime = v48.AbruptStart and 2 or 3;
            end;
        end;

        v48.Action = "Play";
        u47 = v48;
    end;
end;

local function updateSong(p49) -- Line: 413
    -- upvalues: u47 (ref), u4 (ref), u9 (ref)
    if p49.Action == "Stopped" then
        if p49.LastAction ~= "Stopped" then
            p49.Activated = false;
            p49.Sound:Stop();
        end;
    elseif p49.Action == "FadeOut" then
        if p49.LastAction ~= "FadeOut" then
            p49.StopTime = tick();
        end;

        if p49.Activated then
            local v50 = tick() - p49.StopTime;
            local v51 = p49.FadeOutTime or 3;

            if u47 and u47.AbruptStart then
                v51 = v51 * 0.5;
            end;

            if v51 < v50 then
                v50 = v51;
            end;

            local v52 = v50 / v51;

            if p49.NoFadeIn and (p49.Activated and v52 >= 0.9999) then
                p49.Activated = false;
                p49.Sound:Stop();
            end;

            if p49.Activated then
                p49.Sound.Volume = (u4 and 0 or p49.Volume - p49.Volume * v52) * u9;
            end;
        end;
    elseif p49.Action == "Play" then
        if p49.LastAction ~= "Play" then
            p49.StartTime = tick();

            if p49.NoFadeIn and p49.Activated then
                p49.Sound:Stop();
            end;
        end;

        if p49.ImmediateStart then
            p49.Sound.Volume = p49.Volume * ((p49.Silent or u4) and 0 or u9);

            if not p49.Activated then
                p49.Activated = true;
                p49.Sound:Play();
            end;
        else
            local v53 = tick() - p49.StartTime;

            if p49.Silent then
                p49.Sound.Volume = 0;
            elseif v53 < 1 then
                p49.Sound.Volume = 0;
            else
                local v54 = v53 - 1;
                local v55 = p49.AbruptStart and 0.01 or 2;

                if v55 < v54 then
                    v54 = v55;
                end;

                local v56 = u4 and 0 or v54 / v55;

                if p49.Activated then
                    if not p49.Sound.IsPlaying and v56 > 0.001 then
                        p49.Sound:Play();
                    end;

                    p49.Sound.Volume = p49.Volume * v56 * u9;
                elseif v56 >= 0.9999 then
                    p49.Activated = true;
                    p49.Sound:Play();
                    p49.Sound.Volume = p49.Volume * u9;
                end;
            end;
        end;
    end;

    p49.LastAction = p49.Action;
end;

function u1.ForceUpdate() -- Line: 549
    -- upvalues: u11 (ref), u3 (copy), u47 (ref), checkZone (copy), u2 (copy), updateSong (copy)
    local v57;

    if u11 then
        v57 = u3[u11];

        if v57 == u47 then
            v57 = nil;
        end;
    else
        v57 = checkZone();
    end;

    if v57 then
        if u47 then
            if u47.ImmediateEnd or v57.ImmediateStart then
                u47.Action = "Stopped";
            else
                u47.Action = "FadeOut";
                u47.FadeOutTime = v57.AbruptStart and 2 or 3;
            end;
        end;

        v57.Action = "Play";
        u47 = v57;
    end;

    for _, v in ipairs(u2) do
        updateSong(v);
    end;
end;

function u1.UpdateLoop() -- Line: 558
    -- upvalues: u26 (ref), u11 (ref), u3 (copy), u47 (ref), checkZone (copy), u7 (ref), u1 (copy), u8 (ref), u9 (ref), u2 (copy), updateSong (copy)
    local v58 = 0;

    while true do
        if u26 or v58 % 10 == 0 then
            u26 = false;
            local v59;

            if u11 then
                v59 = u3[u11];

                if v59 == u47 then
                    v59 = nil;
                end;
            else
                v59 = checkZone();
            end;

            if v59 then
                if u47 then
                    if u47.ImmediateEnd or v59.ImmediateStart then
                        u47.Action = "Stopped";
                    else
                        u47.Action = "FadeOut";
                        u47.FadeOutTime = v59.AbruptStart and 2 or 3;
                    end;
                end;

                v59.Action = "Play";
                u47 = v59;
            end;
        end;

        if v58 % 3 == 0 then
            u7 = u1.UpdateSoundDampening();
            u8 = u8 + (u7 - u8) * 0.2;
            u9 = 1 - math.min(u8, 0.95);
        end;

        v58 = v58 + 1;

        for _, v in ipairs(u2) do
            updateSong(v);
        end;

        task.wait(0.05);
    end;
end;

function u1.SetSilence(p60) -- Line: 600
    -- upvalues: u10 (ref)
    u10 = p60;
end;

return u1;