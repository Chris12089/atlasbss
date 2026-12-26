-- Decompiled with Potassium's decompiler.

local StickerPlacer = require(game.ReplicatedStorage.Stickers.StickerPlacer);
local Mouse = game:GetService("Players").LocalPlayer:GetMouse();
local UserInputService = game:GetService("UserInputService");

if UserInputService.MouseEnabled then
    Mouse.Button1Down:Connect(function() -- Line: 32
        -- upvalues: StickerPlacer (copy)
        StickerPlacer.ResolveMouseClick();
    end);

    return;
end;

UserInputService.TouchTap:Connect(function(p1, p2) -- Line: 36
    -- upvalues: StickerPlacer (copy)
    if p2 then
        return;
    end;

    local v3 = game.Workspace.CurrentCamera:ScreenPointToRay(p1[1].X, p1[1].Y, 0);
    StickerPlacer.ResolveMouseClick(v3);
end);