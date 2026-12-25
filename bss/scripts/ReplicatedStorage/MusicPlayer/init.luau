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

function u1.SetExtraZone(p18, p19, p20) -- Line: 87
    -- upvalues: u3 (copy)
    local v21 = u3[p18];

    if v21 then
        v21.ExtraZone = p19 and { p19, p20 };
    end;
end;

function u1.UpdateSoundDampening() -- Line: 95
    -- upvalues: u5 (ref)
    if #u5 <= 0 then
        return 0;
    end;

    local CurrentCamera = game.Workspace.CurrentCamera;

    if not CurrentCamera then
        return 0;
    end;

    local Position = CurrentCamera.CFrame.Position;
    local v22 = 0;
    local v23 = {};

    for _, v in ipairs(u5) do
        if v.Part and v.Part.Parent then
            local v24 = v.Part.Position - Position;
            local v25 = v24:Dot(v24);

            if v25 <= v.Rad2 then
                local v26 = (1 - math.sqrt(v25) * v.InvRad) * v.Power;
                v22 = math.max(v26, v22);
            end;

            table.insert(v23, v);
        end;
    end;

    u5 = v23;

    return v22;
end;

local u27 = {};

function u1.IsForcedOn(p28) -- Line: 163
    -- upvalues: u27 (copy)
    return u27[p28] == true;
end;

function u1.SetMute(p29) -- Line: 169
    -- upvalues: u27 (copy), u4 (ref)
    if p29 then
        table.clear(u27);
    end;

    u4 = p29;
end;

function u1.GetMuted() -- Line: 186
    -- upvalues: u4 (ref), u27 (copy)
    local v30 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v31;

    if v30.Settings == nil then
        v31 = false;
    else
        v31 = v30.Settings.MusicMuted == true;
    end;

    u4 = v31;

    if next(u27) ~= nil then
        u4 = false;
    end;

    return u4;
end;

local u32 = false;

for _, child in ipairs(script:GetChildren()) do
    local v33 = {};
    local v34, v35, v36;

    if child:FindFirstChild("Zones") then
        v34 = child;
        local v37 = (-1 / 0);
        local v38 = (1 / 0);
        local v39 = (1 / 0);
        local v40 = (1 / 0);
        local v41 = (-1 / 0);
        local v42 = (-1 / 0);

        for _, child2 in ipairs(child.Zones:GetChildren()) do
            local Position = child2.Position;
            local v43 = child2.Size * Vector3.new(0.5, 0.5, 0.5);
            local v44 = Position - v43;
            local v45 = Position + v43;

            if v44.X < v38 then
                v38 = v44.X;
            end;

            if v44.Y < v39 then
                v39 = v44.Y;
            end;

            if v44.Z < v40 then
                v40 = v44.Z;
            end;

            if v41 < v45.X then
                v41 = v45.X;
            end;

            if v42 < v45.Y then
                v42 = v45.Y;
            end;

            if v37 < v45.Z then
                v37 = v45.Z;
            end;

            table.insert(v33, { v44, v45 });
        end;

        v35 = Vector3.new(v38, v39, v40);
        v36 = Vector3.new(v41, v42, v37);
    else
        v34 = child;
        v35 = nil;
        v36 = nil;
    end;

    local v46 = v34:FindFirstChild("Event") ~= nil;
    local v47 = v34:FindFirstChild("Silent") ~= nil;
    local v48 = {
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
        Name = v34.Name,
        Sound = v34.Sound,
        Volume = v34:FindFirstChild("BaseVolume").Value,
        Zones = v33,
        BoundingZoneMin = v35,
        BoundingZoneMax = v36,
        Silent = v47,
        Event = v46
    };
    v48.Sound.Playing = false;
    v48.Sound.Volume = 0;

    if v34:FindFirstChild("Priority") then
        v48.Priority = v34.Priority.Value;
    end;

    if v34:FindFirstChild("AbruptStart") then
        v48.AbruptStart = v34.AbruptStart.Value;
    end;

    if v34:FindFirstChild("AbruptEnd") then
        v48.AbruptEnd = v34.AbruptEnd.Value;
    end;

    if v34:FindFirstChild("ImmediateStart") then
        v48.ImmediateStart = v34.ImmediateStart.Value;
    end;

    if v34:FindFirstChild("ImmediateEnd") then
        v48.ImmediateEnd = v34.ImmediateEnd.Value;
    end;

    if v34:FindFirstChild("PlayOnce") then
        v48.PlayOnce = v34.PlayOnce.Value;
    end;

    table.insert(u2, v48);
    u3[v48.Name] = v48;
end;

local Players = game:GetService("Players");

local function checkZone() -- Line: 283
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
    local v49 = 0;
    local v50 = nil;

    for _, v in pairs(u2) do
        local v51 = false;
        local v52;

        if v.Silent then
            v51 = u10;
            v52 = v;
        elseif v.Event then
            v51 = game.Workspace.EventSong.Value == v.Name;
            v52 = v;
        else
            local BoundingZoneMin = v.BoundingZoneMin;
            local BoundingZoneMax = v.BoundingZoneMax;

            if BoundingZoneMin.X <= X and (BoundingZoneMin.Y <= Y and (BoundingZoneMin.Z <= Z and (X <= BoundingZoneMax.X and (Y <= BoundingZoneMax.Y and Z < BoundingZoneMax.Z)))) then
                v52 = v;

                for _, v2 in ipairs(v.Zones) do
                    if v2[1].X < X and (v2[1].Y < Y and (v2[1].Z < Z and (X < v2[2].X and (Y < v2[2].Y and Z < v2[2].Z)))) then
                        v51 = true;
                        break;
                    end;
                end;
            else
                v52 = v;
            end;

            local ExtraZone = v52.ExtraZone;

            if ExtraZone and (ExtraZone[1].X < X and (ExtraZone[1].Y < Y and (ExtraZone[1].Z < Z and (X < ExtraZone[2].X and (Y < ExtraZone[2].Y and Z < ExtraZone[2].Z))))) then
                v51 = true;
            end;
        end;

        if v51 and v49 < v52.Priority then
            v49 = v52.Priority;
            v50 = v52;
        end;
    end;

    return v50;
end;

local u53 = nil;

local function selectSong() -- Line: 398
    -- upvalues: u11 (ref), u3 (copy), u53 (ref), checkZone (copy)
    local v54;

    if u11 then
        v54 = u3[u11];

        if v54 == u53 then
            v54 = nil;
        end;
    else
        v54 = checkZone();
    end;

    if v54 then
        if u53 then
            if u53.ImmediateEnd or v54.ImmediateStart then
                u53.Action = "Stopped";
            else
                u53.Action = "FadeOut";
                u53.FadeOutTime = v54.AbruptStart and 2 or 3;
            end;
        end;

        v54.Action = "Play";
        u53 = v54;
    end;
end;

local function updateSong(p55) -- Line: 449
    -- upvalues: u53 (ref), u4 (ref), u9 (ref)
    if p55.Action == "Stopped" then
        if p55.LastAction ~= "Stopped" then
            p55.Activated = false;
            p55.Sound:Stop();
        end;
    elseif p55.Action == "FadeOut" then
        if p55.LastAction ~= "FadeOut" then
            p55.StopTime = tick();
        end;

        if p55.Activated then
            local v56 = tick() - p55.StopTime;
            local v57 = p55.FadeOutTime or 3;

            if u53 and u53.AbruptStart then
                v57 = v57 * 0.5;
            end;

            if v57 < v56 then
                v56 = v57;
            end;

            local v58 = v56 / v57;

            if p55.NoFadeIn and (p55.Activated and v58 >= 0.9999) then
                p55.Activated = false;
                p55.Sound:Stop();
            end;

            if p55.Activated then
                p55.Sound.Volume = (u4 and 0 or p55.Volume - p55.Volume * v58) * u9;
            end;
        end;
    elseif p55.Action == "Play" then
        if p55.LastAction ~= "Play" then
            p55.StartTime = tick();

            if p55.NoFadeIn and p55.Activated then
                p55.Sound:Stop();
            end;
        end;

        if p55.ImmediateStart then
            p55.Sound.Volume = p55.Volume * ((p55.Silent or u4) and 0 or u9);

            if not p55.Activated then
                p55.Activated = true;
                p55.Sound:Play();
            end;
        else
            local v59 = tick() - p55.StartTime;

            if p55.Silent then
                p55.Sound.Volume = 0;
            elseif v59 < 1 then
                p55.Sound.Volume = 0;
            else
                local v60 = v59 - 1;
                local v61 = p55.AbruptStart and 0.01 or 2;

                if v61 < v60 then
                    v60 = v61;
                end;

                local v62 = u4 and 0 or v60 / v61;

                if p55.Activated then
                    if not p55.Sound.IsPlaying and v62 > 0.001 then
                        p55.Sound:Play();
                    end;

                    p55.Sound.Volume = p55.Volume * v62 * u9;
                elseif v62 >= 0.9999 then
                    p55.Activated = true;
                    p55.Sound:Play();
                    p55.Sound.Volume = p55.Volume * u9;
                end;
            end;
        end;
    end;

    p55.LastAction = p55.Action;
end;

function u1.ForceUpdate() -- Line: 585
    -- upvalues: u11 (ref), u3 (copy), u53 (ref), checkZone (copy), u2 (copy), updateSong (copy)
    local v63;

    if u11 then
        v63 = u3[u11];

        if v63 == u53 then
            v63 = nil;
        end;
    else
        v63 = checkZone();
    end;

    if v63 then
        if u53 then
            if u53.ImmediateEnd or v63.ImmediateStart then
                u53.Action = "Stopped";
            else
                u53.Action = "FadeOut";
                u53.FadeOutTime = v63.AbruptStart and 2 or 3;
            end;
        end;

        v63.Action = "Play";
        u53 = v63;
    end;

    for _, v in ipairs(u2) do
        updateSong(v);
    end;
end;

function u1.SetForcedOn(p64, p65) -- Line: 595
    -- upvalues: u27 (copy), u1 (copy), u11 (ref), u3 (copy), u53 (ref), checkZone (copy), u2 (copy)
    if p65 and (not u27[p64] and u1.GetMuted()) then
        local v66;

        if u11 then
            v66 = u3[u11];

            if v66 == u53 then
                v66 = nil;
            end;
        else
            v66 = checkZone();
        end;

        if v66 then
            if u53 then
                if u53.ImmediateEnd or v66.ImmediateStart then
                    u53.Action = "Stopped";
                else
                    u53.Action = "FadeOut";
                    u53.FadeOutTime = v66.AbruptStart and 2 or 3;
                end;
            end;

            v66.Action = "Play";
            u53 = v66;
        end;

        for _, v in ipairs(u2) do
            if v ~= u53 and v.Activated then
                v.Action = "Stopped";
            end;
        end;
    end;

    u27[p64] = p65 and true or nil;
    u1.GetMuted();
    u1.ForceUpdate();
end;

function u1.UpdateLoop() -- Line: 615
    -- upvalues: u32 (ref), u11 (ref), u3 (copy), u53 (ref), checkZone (copy), u7 (ref), u1 (copy), u8 (ref), u9 (ref), u2 (copy), updateSong (copy)
    local v67 = 0;

    while true do
        if u32 or v67 % 10 == 0 then
            u32 = false;
            local v68;

            if u11 then
                v68 = u3[u11];

                if v68 == u53 then
                    v68 = nil;
                end;
            else
                v68 = checkZone();
            end;

            if v68 then
                if u53 then
                    if u53.ImmediateEnd or v68.ImmediateStart then
                        u53.Action = "Stopped";
                    else
                        u53.Action = "FadeOut";
                        u53.FadeOutTime = v68.AbruptStart and 2 or 3;
                    end;
                end;

                v68.Action = "Play";
                u53 = v68;
            end;
        end;

        if v67 % 3 == 0 then
            u7 = u1.UpdateSoundDampening();
            u8 = u8 + (u7 - u8) * 0.2;
            u9 = 1 - math.min(u8, 0.95);
        end;

        v67 = v67 + 1;

        for _, v in ipairs(u2) do
            updateSong(v);
        end;

        task.wait(0.05);
    end;
end;

function u1.SetSilence(p69) -- Line: 657
    -- upvalues: u10 (ref)
    u10 = p69;
end;

return u1;