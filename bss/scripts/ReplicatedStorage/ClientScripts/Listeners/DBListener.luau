-- Decompiled with Potassium's decompiler.

local Events = require(game.ReplicatedStorage.Events);
local DigitalBeeQuests = require(game.ReplicatedStorage.DigitalBeeQuests);
local u9 = {
    HideBee = function(p1) -- Line: 13
        p1.Bee:Destroy();
    end,

    BodyGlitchFX = function(p2) -- Line: 21
        local Bee = p2.Bee;

        if not Bee.Parent then
            return;
        end;

        require(game.ReplicatedStorage.GlitchFX).GlitchDigitalBee(Bee);
    end,

    GlitchFXAtPos = function(p3) -- Line: 31
        local Pos = p3.Pos;
        local Size = p3.Size;
        local CCount = p3.CCount;
        require(game.ReplicatedStorage.GlitchFX).AuraAroundPos(Pos, Size, CCount);
    end,

    FaceGlitchFX = function(p4) -- Line: 40
        local Bee = p4.Bee;

        if not Bee.Parent then
            return;
        end;

        require(game.ReplicatedStorage.GlitchFX).GlitchDigitalBeeFace(Bee);
    end,

    DisplayOnFace = function(p5) -- Line: 51
        if not p5.Bee.Parent then
            return;
        end;

        local _ = p5.Texture;
    end,

    RevealAR = function(p6) -- Line: 58
        local _ = p6.Bee;
    end,

    SetStep = function(p7) -- Line: 64
        -- upvalues: DigitalBeeQuests (copy)
        DigitalBeeQuests.InitStep(p7.Step or 1, true);
    end,

    MakeVisible = function(p8) -- Line: 70
        local Bee = p8.Bee;
        Bee.Transparency = 0;
        Bee.Wings.Transparency = 0.6;
        Bee.Antenna.Transparency = 0;
        Bee.AntennaBall.Transparency = 0;
        Bee.AntennaBase.Transparency = 0;
        Bee.ComputerFrame.Transparency = 0;
        Bee.BottomTexture.Transparency = 0;
        Bee.FaceTexture.Transparency = 1;
        Bee.LeftTexture.Transparency = 0;
        Bee.RightTexture.Transparency = 0;
        Bee.FaceGui.Frame.Visible = true;
    end
};
Events.ClientListen("DigitalBeeEvent", function(p10, p11) -- Line: 93
    -- upvalues: u9 (copy)
    local v12 = u9[p10];

    if not v12 then
        return;
    end;

    v12(p11);
end);

return {};