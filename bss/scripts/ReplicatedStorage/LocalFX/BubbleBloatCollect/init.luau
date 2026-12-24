-- Decompiled with Potassium's decompiler.

return ({
    Run = function(p1) -- Line: 6, Name: Run
        local Char = p1.Char;
        local u2 = require(game.ReplicatedStorage.LocalPopStarManager).CharToStar(Char);

        if not u2 then
            return;
        end;

        u2.CollectColor = 1;
        local Model = u2.Model;
        local NumberTween = require(game.ReplicatedStorage.NumberTween);
        local u3 = script.Orb:Clone();
        local Pos = p1.Pos;
        u3.Position = Pos;
        u3.Parent = workspace.Particles;
        game:GetService("Debris"):AddItem(u3, 2);
        local Position = Model.Position;
        NumberTween.new({
            Dur = 0.35,
            EasingDir = Enum.EasingDirection.In,
            EasingStyle = Enum.EasingStyle.Quad,

            OnUpdate = function(p4) -- Line: 46, Name: OnUpdate
                -- upvalues: Model (copy), Position (ref), Pos (copy), u3 (copy)
                if Model and Model.Parent then
                    Position = Model.Position;
                end;

                u3.Position = Pos:Lerp(Position, p4);
                u3.Transparency = p4 * p4;
            end,

            OnComplete = function() -- Line: 61, Name: OnComplete
                -- upvalues: u2 (copy), u3 (copy)
                u2.CollectColor = 1;

                if u3:FindFirstChild("ParticleEmitter") then
                    u3.ParticleEmitter.Enabled = false;
                end;
            end
        }):Play();
    end
}).Run;