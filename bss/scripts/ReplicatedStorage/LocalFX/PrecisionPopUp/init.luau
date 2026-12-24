-- Decompiled with Potassium's decompiler.

game:GetService("TweenService");

return function(p1) -- Line: 6, Name: run
    local LocalPlayer = game:GetService("Players").LocalPlayer;

    if not LocalPlayer then
        return;
    end;

    local Character = LocalPlayer.Character;

    if not Character then
        return;
    end;

    if not Character:FindFirstChild("Head") then
        return nil;
    end;

    local Head = Character.Head;
    local Pos = p1.Pos;
    local Stacks = p1.Stacks;
    local BeamID = p1.BeamID;
    local v2 = 0;

    if BeamID then
        local LocalFX = require(game.ReplicatedStorage.LocalFX);

        for i = 1, 3 do
            LocalFX.ClientRun("LocalTargetPracticeBeam", {
                Action = "TurnPurple",
                ID = BeamID + (i - 1)
            });
            local _ = i;
        end;

        local _ = v2 + 3;
    end;

    require(game.ReplicatedStorage.CharacterGui).DisplayPopUp(Pos + Vector3.new(0, 1, 0), script.PrecisionPopup.Texture, "SpinIn");
    local v3 = script.PrecisionSound:Clone();
    v3.TimePosition = math.min(Stacks, 9) * 2.666666;
    require(game.ReplicatedStorage.SoundTools);
    v3.Parent = Head;
    v3.Volume = 1.25;
    v3:Play();
    game:GetService("Debris"):AddItem(v3, 2.66);
end;