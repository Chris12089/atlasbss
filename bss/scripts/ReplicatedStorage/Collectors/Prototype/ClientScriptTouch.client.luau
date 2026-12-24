-- Decompiled with Potassium's decompiler.

local LocalCollect = require(game.ReplicatedStorage.Collectors.LocalCollect);
local UserInputService = game:GetService("UserInputService");

while not UserInputService.TouchEnabled do
    task.wait(0.25);
end;

local Collectors = require(game.ReplicatedStorage.Collectors);
local script_Parent = script.Parent;
local Stat = Collectors.GetStat(script_Parent.Name, "Cooldown");
local u1 = 0;
local StringValue = Instance.new("StringValue");
StringValue.Name = "toolanim";
StringValue.Value = "Slash";
local u2 = nil;
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);

local function getSwingSpeedMultiplier() -- Line: 40
    -- upvalues: ClientStatCache (copy)
    return ClientStatCache:Get().Transient.CollectorSpeed or 1;
end;

function touchStarted(u3, p4)
    -- upvalues: u2 (ref), Stat (copy), ClientStatCache (copy), u1 (ref), StringValue (copy), script_Parent (copy), LocalCollect (copy)
    if p4 then
        return;
    end;

    if u2 ~= nil then
        return;
    end;

    u2 = u3;
    local u5 = u3;
    local u6 = nil;
    u6 = u3.Changed:Connect(function(p7) -- Line: 58
        -- upvalues: u3 (copy), u5 (ref), u2 (ref), u6 (ref)
        if p7 == "UserInputState" and (u3.UserInputState == Enum.UserInputState.End or u3.UserInputState == Enum.UserInputState.Cancel) then
            if u5 == u2 then
                u2 = nil;
            end;

            u5 = nil;
            u6:Disconnect();
        end;
    end);

    while u5 ~= nil and u2 == u5 do
        local v8 = Stat;
        local v9 = ClientStatCache:Get().Transient.CollectorSpeed or 1;

        if v9 ~= 1 then
            v8 = v8 / v9;
        end;

        if u1 + v8 - tick() < 0 then
            StringValue:Clone().Parent = script_Parent;
            LocalCollect.Run(script_Parent);
            u1 = tick();
        end;

        task.wait();
    end;
end;

function releaseAll()
    -- upvalues: u2 (ref)
    u2 = nil;
end;

local u10 = {};

function onEquippedLocal(p11)
    -- upvalues: u10 (copy), UserInputService (copy)
    table.insert(u10, UserInputService.TouchStarted:Connect(touchStarted));
    table.insert(u10, UserInputService.WindowFocusReleased:Connect(releaseAll));
end;

local function onUnequip() -- Line: 122
    -- upvalues: u10 (copy), script_Parent (copy)
    for _, v in ipairs(u10) do
        v:Disconnect();
    end;

    task.wait();
    local v12 = script_Parent.Parent and game:GetService("Players").LocalPlayer;

    if v12 then
        local Character = v12.Character;
        local v13 = Character and Character:FindFirstChildOfClass("Humanoid");

        if v13 then
            v13:EquipTool(script_Parent);
        end;
    end;
end;

script_Parent.Equipped:connect(onEquippedLocal);
script_Parent.Unequipped:connect(onEquippedLocal);