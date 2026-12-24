-- Decompiled with Potassium's decompiler.

local v1 = {};
local Children = game:GetService("Workspace"):WaitForChild("Gates"):GetChildren();

function v1.UpdateGateColors() -- Line: 9
    -- upvalues: Children (copy)
    local v2 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v2 then
        return;
    end;

    local StatReqs = require(game.ReplicatedStorage.StatReqs);

    for _, v in ipairs(Children) do
        local Requirements = require(v:FindFirstChild("Requirements"));
        local v3 = StatReqs.Check(v2, Requirements);

        if v:FindFirstChild("Door") then
            local Door = v.Door;
            Door.CanCollide = not v3;

            if not Door:FindFirstChild("DefaultTransparency") then
                if v3 then
                    Door.Color = Color3.fromRGB(0, 255, 0);
                    Door.Transparency = 0.5;
                else
                    Door.Color = Color3.fromRGB(255, 0, 0);
                    Door.Transparency = 0.1;
                end;
            end;
        end;

        local LockDisplay = v:FindFirstChild("LockDisplay");

        if LockDisplay then
            if v3 then
                LockDisplay.Decal.Transparency = 1;
            else
                LockDisplay.Decal.Transparency = 0;
            end;
        end;
    end;
end;

return v1;