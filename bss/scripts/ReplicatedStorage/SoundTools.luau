-- Decompiled with Potassium's decompiler.

local v1 = {};
local Baseplate = game.Workspace:WaitForChild("Baseplate");
local Position = Baseplate.Position;
local Debris = game:GetService("Debris");

function v1.Play(u2, p3, p4, p5, p6) -- Line: 9
    -- upvalues: Debris (copy), Baseplate (copy), Position (copy)
    local u7 = nil;

    if p6 then
        u2.Parent = p6;

        if p4 then
            Debris:AddItem(u2, p4);
        end;
    else
        if p5 then
            u7 = Instance.new("Part");
            u7.Transparency = 1;
            u7.Anchored = true;
            u7.CanCollide = false;
        else
            u7 = Instance.new("Attachment");
        end;

        u7.Parent = Baseplate;
        u7.Position = p3 - Position;
        u2.Parent = u7;

        if p4 then
            Debris:AddItem(u7, p4);
        end;
    end;

    if not p4 then
        u2.Ended:connect(function() -- Line: 47
            -- upvalues: u7 (ref), u2 (copy)
            if u7 then
                u7:Destroy();

                return;
            end;

            u2:Destroy();
        end);
    end;

    u2:Play();
end;

return v1;