-- Decompiled with Potassium's decompiler.

game:GetService("TweenService");
game:GetService("Debris");
require(game.ReplicatedStorage.SoundTools);
local ScaleModel = require(game.ReplicatedStorage.Utils.ScaleModel);
local NumberTween = require(game.ReplicatedStorage.NumberTween);

return function(p1) -- Line: 12, Name: run
    -- upvalues: ScaleModel (copy), NumberTween (copy)
    local Pos = p1.Pos;

    if not Pos then
        return;
    end;

    local u2 = script.PartyPopperModel:Clone();
    local PrimaryPartCFrame = u2:GetPrimaryPartCFrame();
    local v3 = PrimaryPartCFrame + (CFrame.new(Pos).Position - PrimaryPartCFrame.Position);
    u2.Parent = workspace;
    u2.PartyHat.Sound:Play();
    u2:SetPrimaryPartCFrame(v3);
    local u4 = 0;
    local u5 = 0;

    local function setRotation(p6) -- Line: 49
        -- upvalues: u5 (ref), u4 (ref), u2 (copy)
        u5 = p6;
        local PrimaryPartCFrame2 = u2:GetPrimaryPartCFrame();
        local v7 = CFrame.Angles(0, math.rad(p6 - u4), 0):ToObjectSpace(PrimaryPartCFrame2);
        u2:SetPrimaryPartCFrame((CFrame.fromMatrix(PrimaryPartCFrame2.Position, v7.XVector, v7.YVector, v7.ZVector)));
        u4 = p6;
    end;

    local u8 = 1;

    local function setScale(p9) -- Line: 68
        -- upvalues: u8 (ref), ScaleModel (ref), u2 (copy)
        ScaleModel(u2, p9 / u8);
        u8 = p9;
    end;

    ScaleModel(u2, 0.1 / u8);
    u8 = 0.1;
    NumberTween.new({
        Dur = 1.75,
        Start = 0.1,
        Goal = 2,
        EasingStyle = Enum.EasingStyle.Quad,
        EasingDir = Enum.EasingDirection.Out,
        OnUpdate = setScale,

        OnComplete = function() -- Line: 89, Name: OnComplete
            -- upvalues: u2 (copy), NumberTween (ref), u8 (ref), ScaleModel (ref), Pos (copy)
            for _, child in ipairs(u2.PartyHat.Attachment:GetChildren()) do
                child.Enabled = false;
            end;

            task.wait(0.5);
            NumberTween.new({
                Dur = 0.25,
                EasingStyle = Enum.EasingStyle.Cubic,
                EasingDir = Enum.EasingDirection.Out,

                OnUpdate = function(p10) -- Line: 99, Name: OnUpdate
                    -- upvalues: u8 (ref), ScaleModel (ref), u2 (ref), Pos (ref)
                    local v11 = 1 - p10;
                    local v12 = 2 * v11;
                    ScaleModel(u2, v12 / u8);
                    u8 = v12;
                    local v13 = Pos + Vector3.new(0, 9.5 * v11 + -4 * p10, 0);
                    local PrimaryPartCFrame2 = u2:GetPrimaryPartCFrame();
                    u2:PivotTo(PrimaryPartCFrame2 + (v13 - PrimaryPartCFrame2.Position));
                end,

                OnComplete = function() -- Line: 110, Name: OnComplete
                    -- upvalues: u2 (ref)
                    u2:Destroy();
                end
            }):Play();
        end
    }):Play();
    NumberTween.new({
        Dur = 1.75,
        Start = 0,
        Goal = 1080,
        EasingStyle = Enum.EasingStyle.Sine,
        EasingDir = Enum.EasingDirection.Out,
        OnUpdate = setRotation
    }):Play();
    NumberTween.new({
        Dur = 1.155,
        Start = 0,
        Goal = 9.5,
        EasingStyle = Enum.EasingStyle.Quad,
        EasingDir = Enum.EasingDirection.Out,

        OnUpdate = function(p14) -- Line: 143, Name: OnUpdate
            -- upvalues: Pos (copy), u2 (copy)
            local v15 = Pos + Vector3.new(0, p14, 0);
            local PrimaryPartCFrame2 = u2:GetPrimaryPartCFrame();
            u2:PivotTo(PrimaryPartCFrame2 + (v15 - PrimaryPartCFrame2.Position));
        end
    }):Play();
end;