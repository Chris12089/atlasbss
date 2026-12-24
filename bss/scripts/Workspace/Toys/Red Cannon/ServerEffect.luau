-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local Backplate = script_Parent:WaitForChild("Model"):WaitForChild("Barrel").Backplate;
local WorldPosition = Backplate.Mount.WorldPosition;
local _ = Backplate.ExplodePos.WorldPosition;
local WorldPosition2 = Backplate.ShootAt.WorldPosition;
local Unit = (WorldPosition2 - WorldPosition).Unit;
CFrame.new(WorldPosition, WorldPosition + Unit);
local _ = Unit * script_Parent.Force.Value;
local Sound = script_Parent.Sound;

return function(u1) -- Line: 31
    -- upvalues: Sound (copy), WorldPosition2 (copy)
    Sound:Play();
    game:GetService("Players");
    local Character = u1.Character;

    if not (Character:FindFirstChild("UpperTorso") or Character:FindFirstChild("Torso")) then
        return;
    end;

    local _ = Character.PrimaryPart;
    task.spawn(function() -- Line: 64
        -- upvalues: u1 (copy), WorldPosition2 (ref)
        task.wait();
        require(game.ServerStorage.GameEffectsServer).Run({
            Type = "StickerTokenEvent",
            Chance = 0.00004,
            Sticker = "TNT",
            Zone = "Mountain Top Field",
            Dur = 180,
            Source = "Red Cannon",
            Msg = "Oh! The Cannon shot a Sticker into the Mountain Top Field.",
            Target = u1,
            Pos = WorldPosition2
        });
    end);
end;