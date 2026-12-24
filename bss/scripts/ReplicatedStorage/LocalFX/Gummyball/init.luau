-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 3, Name: run
    local GummyballModel = require(game.ReplicatedStorage.AbilityUtils.GummyballModel);

    if p1.Combo then
        GummyballModel.UpdateCombo(p1.ID, p1.Combo);

        return;
    end;

    GummyballModel.new({
        ID = p1.ID,
        OwnerID = p1.OwnerID,
        Pos = p1.Pos,
        Dir = p1.Dir,
        Stacks = p1.Stacks,
        Rect = p1.Rect
    }):Animate();
end;