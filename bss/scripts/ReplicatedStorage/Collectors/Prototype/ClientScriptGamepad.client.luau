-- Decompiled with Potassium's decompiler.

local LocalCollect = require(game.ReplicatedStorage.Collectors.LocalCollect);
local UserInputService = game:GetService("UserInputService");

while not UserInputService.GamepadEnabled do
    task.wait(0.25);
end;

local Collectors = require(game.ReplicatedStorage.Collectors);
local script_Parent = script.Parent;
local Name = script_Parent.Name;
local Stat = Collectors.GetStat(Name, "Cooldown");
local StringValue = Instance.new("StringValue");
StringValue.Name = "toolanim";
StringValue.Value = "Slash";
local u1 = false;
local u2 = 0;
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);

local function getSwingSpeedMultiplier() -- Line: 37
    -- upvalues: ClientStatCache (copy)
    return ClientStatCache:Get().Transient.CollectorSpeed or 1;
end;

local u3 = false;

function collectStart()
    -- upvalues: u1 (ref), u2 (ref), StringValue (copy), script_Parent (copy), LocalCollect (copy), Stat (copy), ClientStatCache (copy), u3 (ref)
    if u1 then
        return;
    end;

    u1 = true;
    local v4 = u2 + 1;
    u2 = v4;

    while u2 == v4 and u1 do
        StringValue:Clone().Parent = script_Parent;
        LocalCollect.Run(script_Parent);
        local v5 = Stat;
        local v6 = ClientStatCache:Get().Transient.CollectorSpeed or 1;

        if v6 ~= 1 then
            v5 = v5 / v6;
        end;

        task.wait(v5);

        if not u3 then
            u1 = false;

            return;
        end;
    end;
end;

local u7 = nil;
UserInputService.Changed:Connect(function(p8) -- Line: 90
    -- upvalues: UserInputService (copy), u3 (ref)
    if p8 ~= "GamepadEnabled" then
        return;
    end;

    if not UserInputService.GamepadEnabled then
        u3 = false;
    end;
end);

function onEquippedLocal(p9)
    -- upvalues: u7 (ref), u3 (ref)
    u7 = tostring(script) .. "RTrigger";
    game:GetService("ContextActionService"):BindAction(u7, function(p10, p11, p12) -- Line: 112
        -- upvalues: u3 (ref)
        if p11 == Enum.UserInputState.Begin then
            u3 = true;
            collectStart();

            return;
        end;

        if p11 ~= Enum.UserInputState.End then
            return Enum.ContextActionResult.Pass;
        end;

        u3 = false;
    end, false, Enum.KeyCode.ButtonR2);
end;

local function onUnequip() -- Line: 136
    -- upvalues: u7 (ref), Name (copy), script_Parent (copy)
    if u7 then
        game:GetService("ContextActionService"):UnbindAction(u7);
        u7 = nil;
    end;

    task.wait(0.1);
    local v13 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v13 then
        return;
    end;

    local v14 = {
        Category = "Collector",
        Type = Name
    };

    if not require(game.ReplicatedStorage.ItemPackages).PlayerHasEquipped(v14, v13) then
        return;
    end;

    local v15 = script_Parent.Parent and game:GetService("Players").LocalPlayer;

    if v15 then
        local Character = v15.Character;
        local v16 = Character and Character:FindFirstChildOfClass("Humanoid");

        if v16 then
            v16:EquipTool(script_Parent);
        end;
    end;
end;

script_Parent.Equipped:connect(onEquippedLocal);
script_Parent.Unequipped:connect(onUnequip);