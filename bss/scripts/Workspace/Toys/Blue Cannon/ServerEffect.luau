-- Decompiled with Potassium's decompiler.

local Backplate = script.Parent:WaitForChild("Model"):WaitForChild("Barrel").Backplate;
local WorldPosition = Backplate.Mount.WorldPosition;
local _ = Backplate.ExplodePos.WorldPosition;
local WorldPosition2 = Backplate.ShootAt.WorldPosition;
CFrame.new(WorldPosition, WorldPosition + (WorldPosition2 - WorldPosition).Unit);

return function(u1) -- Line: 23
    -- upvalues: WorldPosition2 (copy)
    local _ = u1.Character;
    script.Parent.Sound:Play();
    task.spawn(function() -- Line: 39
        -- upvalues: u1 (copy), WorldPosition2 (ref)
        task.wait();
        require(game.ServerStorage.GameEffectsServer).Run({
            Type = "StickerTokenEvent",
            Chance = 0.00004,
            Sticker = "TNT",
            Zone = "Clover Field",
            Dur = 180,
            Source = "Blue Cannon",
            Msg = "Oh! The Cannon shot a Sticker into the Clover Field.",
            Target = u1,
            Pos = WorldPosition2
        });
    end);
end;