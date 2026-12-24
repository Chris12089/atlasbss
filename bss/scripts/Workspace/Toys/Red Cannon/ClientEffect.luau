-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local Backplate = script_Parent:WaitForChild("Model"):WaitForChild("Barrel").Backplate;
local WorldPosition = Backplate.Mount.WorldPosition;
local WorldPosition2 = Backplate.ExplodePos.WorldPosition;
local Unit = (Backplate.ShootAt.WorldPosition - WorldPosition).Unit;
local CFrame_new_ret = CFrame.new(WorldPosition, WorldPosition + Unit);
local u1 = Unit * script_Parent.Force.Value;
local _ = script_Parent.Sound;

return function() -- Line: 29
    -- upvalues: CFrame_new_ret (copy), u1 (copy), WorldPosition2 (copy)
    local Character = game:GetService("Players").LocalPlayer.Character;

    if not (Character:FindFirstChild("UpperTorso") or Character:FindFirstChild("Torso")) then
        return;
    end;

    local PrimaryPart = Character.PrimaryPart;
    PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
    Character:SetPrimaryPartCFrame(CFrame_new_ret);
    PrimaryPart:ApplyImpulse(Vector3.new(0, 10, 0));
    task.wait(0.08333333333333333);
    Character:SetPrimaryPartCFrame(CFrame_new_ret);
    PrimaryPart.AssemblyLinearVelocity = u1;
    local Explosion = Instance.new("Explosion");
    Explosion.BlastPressure = 0;
    Explosion.Position = WorldPosition2;
    Explosion.Parent = game.Workspace;
end;