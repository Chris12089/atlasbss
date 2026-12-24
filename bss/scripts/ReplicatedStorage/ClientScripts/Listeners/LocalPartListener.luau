-- Decompiled with Potassium's decompiler.

local Events = require(game.ReplicatedStorage.Events);
Events.ClientListen("LocalPartEvent", function(p1, p2, p3) -- Line: 6
    if p2 ~= "SetTransparency" then
        return;
    end;

    p1.Transparency = p3.Value;
    p1.CanCollide = p3.Value < 1;
end);
Events.ClientListen("UpdateNightPlatforms", function(p4) -- Line: 18
    require(game.ReplicatedStorage.ClientScripts.LocalPartTools).UpdateNightPlatforms(p4);
end);
Events.ClientListen("UpdateXmasTree", function(p5) -- Line: 28
    require(game.ReplicatedStorage.ClientStatCache):Get().Ornaments = p5;
    require(game.ReplicatedStorage.XmasTreeTools).LocalCreateActiveOrnamentModels();
end);
Events.ClientListen("ForceEvent", function(p6) -- Line: 62
    local LocalPlayer = game:GetService("Players").LocalPlayer;

    if not LocalPlayer then
        return;
    end;

    local Character = LocalPlayer.Character;

    if not Character then
        return;
    end;

    if Character:FindFirstChild("Humanoid") then
        Character.Humanoid:ChangeState(Enum.HumanoidStateType.FallingDown);
    end;

    local UpperTorso = Character:FindFirstChild("UpperTorso");

    if not UpperTorso then
        return;
    end;

    UpperTorso.Velocity = UpperTorso.Velocity + p6;
end);

return {};