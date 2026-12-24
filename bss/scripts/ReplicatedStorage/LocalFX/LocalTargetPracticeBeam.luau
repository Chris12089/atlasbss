-- Decompiled with Potassium's decompiler.

local u1 = {};
local Value = game.ReplicatedStorage.Config.TargetPracticeBeamDur.Value;
local u2 = Value - 0.3;
local Color3_fromRGB_ret = Color3.fromRGB(144, 119, 87);
local Color3_fromRGB_ret2 = Color3.fromRGB(178, 80, 43);
local Color3_fromRGB_ret3 = Color3.fromRGB(119, 85, 255);
Color3.fromRGB(126, 65, 218);
local Color3_fromRGB_ret4 = Color3.fromRGB(100, 99, 92);
local Color3_fromRGB_ret5 = Color3.fromRGB(252, 27, 7);
local Color3_fromRGB_ret6 = Color3.fromRGB(90, 61, 255);
local u3 = nil;
local u4 = nil;

function isOnDisk(p5, p6, p7, p8)
    local v9 = p5.Y - p6.Y;

    if v9 < -5 or (p8 or 20) < v9 then
        return false;
    end;

    local v10 = p5.X - p6.X;
    local v11 = p5.Z - p6.Z;

    return v10 * v10 + v11 * v11 <= p7 * p7;
end;

function getPlayerPosition(p12)
    local Character = p12.Character;

    if not Character then
        return nil;
    end;

    local PrimaryPart = Character.PrimaryPart;

    if PrimaryPart then
        return PrimaryPart.Position;
    end;

    return nil;
end;

local u13 = 0;

function u1.UpdateBeams(p14) -- Line: 67
    -- upvalues: u13 (ref), u3 (ref), u2 (copy), Value (copy), Color3_fromRGB_ret5 (copy), u4 (ref)
    local LocalPlayer = game:GetService("Players").LocalPlayer;
    local v15 = false;
    local v16 = tick();
    local v17;

    if v16 - u13 > 0.1 then
        v17 = getPlayerPosition(LocalPlayer);

        if v17 then
            v15 = true;
            u13 = v16;
        end;
    else
        v17 = nil;
    end;

    local v18 = 0;
    local v19 = 0;
    local v20 = {};

    for _, v in pairs(u3) do
        v.Age = v.Age + p14;
        local v21 = 0.8 + 0.2 * math.random();

        if v.Mine and (v.Disk and (v.Disk.Activated and (not v.HasShot and u2 <= v.Age))) then
            v.HasShot = true;

            if v.FE and v.FE.Alive then
                require(game.ReplicatedStorage.LocalFX).ClientRun("Precise Shot", {
                    Start = v.FE.Pos,
                    Goal = v.Pos,
                    SoundSpeed = v21 + v18 * 0.1429
                });
            end;

            v18 = v18 + 1;
        end;

        if Value > v.Age then
            if v15 and (v.Mine and (v.BeamPart.Parent ~= nil and not v.IsPurple)) then
                if isOnDisk(v17, v.Pos, 4.25, 20) then
                    v.BeamPart.Color = Color3_fromRGB_ret5;
                    v.BeamPart.Transparency = 0;
                else
                    v.BeamPart.Color = v.BeamColor;
                    v.BeamPart.Transparency = 0.1;
                end;
            end;

            v19 = v19 + 1;
            v20[v.ID] = v;
        end;
    end;

    if v19 > 0 then
        u3 = v20;

        return;
    end;

    u4:Disconnect();
    u4 = nil;
    u3 = nil;
end;

function u1.InitBeams() -- Line: 159
    -- upvalues: u3 (ref), u4 (ref), u1 (copy)
    if u3 then
        return;
    end;

    u3 = {};
    u4 = game:GetService("RunService").RenderStepped:Connect(u1.UpdateBeams);
end;

function u1.MakeTarget(p22) -- Line: 170
end;

function u1.Make(p23) -- Line: 177
    -- upvalues: u1 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret4 (copy), Value (copy), u3 (ref)
    local LocalPlayer = game:GetService("Players").LocalPlayer;
    u1.InitBeams();
    local v24 = {
        Age = 0,
        Touched = false,
        BeamColorInactive = nil,
        BeamColor = nil,
        ID = p23.ID,
        UID = p23.UID,
        Pos = p23.Pos,
        Player = p23.Player,
        Dur = p23.Dur,
        Mine = LocalPlayer == p23.Player
    };
    local FEID = p23.FEID;
    local Entity = require(game.ReplicatedStorage.LocalFlyingEntity).GetEntity(FEID);

    if not (Entity and Entity.Alive) then
        return;
    end;

    v24.FE = Entity;

    if v24.Mine then
        if p23.Mark then
            v24.BeamColorInactive = Color3_fromRGB_ret3;
            v24.BeamColor = Color3_fromRGB_ret3;
        else
            v24.BeamColorInactive = Color3_fromRGB_ret;
            v24.BeamColor = Color3_fromRGB_ret;
        end;
    else
        v24.BeamColorInactive = Color3_fromRGB_ret4;
        v24.BeamColor = Color3_fromRGB_ret4;
    end;

    local ParticleTools = require(game.ReplicatedStorage.ParticleTools);
    local v25 = ParticleTools:MakeBeam(Entity.Pos, p23.Pos, v24.BeamColorInactive, Value, nil, 0.25);
    v25.Transparency = 0.1;
    v24.BeamPart = v25;
    local v26 = ParticleTools.MakeCrosshairDisk(v24.Pos, 4.25, Value);
    v24.Disk = v26;
    v26.Part.Color = v24.BeamColorInactive;
    u3[v24.ID] = v24;
end;

function u1.Touch(p27) -- Line: 263
    -- upvalues: u3 (ref), Color3_fromRGB_ret2 (copy)
    if not u3 then
        return;
    end;

    local v28 = u3[p27.ID];

    if not v28 then
        return;
    end;

    if not v28.Mine then
        return;
    end;

    if v28.Disk then
        v28.Disk.Activated = true;

        if not v28.IsPurple then
            v28.Disk.Part.Color = Color3.fromRGB(17, 134, 19);
            v28.BeamColor = Color3_fromRGB_ret2;
            v28.BeamPart.Color = v28.BeamColor;
        end;

        v28.Disk.RotationTween:Pause();
    end;
end;

function u1.TurnPurple(p29) -- Line: 291
    -- upvalues: u3 (ref), Color3_fromRGB_ret6 (copy)
    if not u3 then
        return;
    end;

    local v30 = u3[p29.ID];

    if not v30 then
        return;
    end;

    if not v30.Mine then
        return;
    end;

    v30.IsPurple = true;

    if v30.Disk then
        v30.Disk.Part.Color = Color3_fromRGB_ret6;
    end;

    if v30.BeamPart then
        v30.BeamPart.Color = Color3_fromRGB_ret6;
        v30.BeamPart.Transparency = 0;
    end;

    v30.BeamColor = Color3_fromRGB_ret6;
end;

function u1.Run(p31) -- Line: 324
    -- upvalues: u1 (copy)
    local v32 = u1[p31.Action];

    if v32 then
        return v32(p31);
    end;

    return nil;
end;

return u1;