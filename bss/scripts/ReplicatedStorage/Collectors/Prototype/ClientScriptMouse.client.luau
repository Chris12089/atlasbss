-- Decompiled with Potassium's decompiler.

local LocalCollect = require(game.ReplicatedStorage.Collectors.LocalCollect);
local UserInputService = game:GetService("UserInputService");

while not UserInputService.MouseEnabled do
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

local function getSwingSpeedMultiplier() -- Line: 36
    -- upvalues: ClientStatCache (copy)
    return ClientStatCache:Get().Transient.CollectorSpeed or 1;
end;

function collectStart(p3)
    -- upvalues: u1 (ref), u2 (ref), StringValue (copy), script_Parent (copy), LocalCollect (copy), Stat (copy), ClientStatCache (copy), UserInputService (copy)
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

        if not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
            u1 = false;

            return;
        end;
    end;
end;

local u7 = nil;

function onEquippedLocal(u8)
    -- upvalues: u7 (ref)
    if u8 == nil then
        print("Mouse not found");

        return;
    end;

    u7 = u8.Button1Down:connect(function() -- Line: 100
        -- upvalues: u8 (copy)
        collectStart(u8);
    end);
end;

local function onUnequip() -- Line: 129
    -- upvalues: u7 (ref), Name (copy), script_Parent (copy)
    if u7 then
        u7:Disconnect();
        u7 = nil;
    end;

    task.wait(0.1);
    local v9 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v9 then
        return;
    end;

    local v10 = {
        Category = "Collector",
        Type = Name
    };

    if not require(game.ReplicatedStorage.ItemPackages).PlayerHasEquipped(v10, v9) then
        return;
    end;

    local v11 = script_Parent.Parent and game:GetService("Players").LocalPlayer;

    if v11 then
        local Character = v11.Character;
        local v12 = Character and Character:FindFirstChildOfClass("Humanoid");

        if v12 then
            v12:EquipTool(script_Parent);
        end;
    end;
end;

script_Parent.Equipped:connect(onEquippedLocal);
script_Parent.Unequipped:connect(onUnequip);