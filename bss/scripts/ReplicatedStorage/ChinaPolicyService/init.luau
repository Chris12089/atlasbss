-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local PolicyService = game:GetService("PolicyService");
local BindableEvent = Instance.new("BindableEvent");
local BindableEvent2 = Instance.new("BindableEvent");
local u1 = false;
local u2 = true;
local u3 = false;
local u4 = false;
local v5 = {};

for _, child in pairs(script:GetChildren()) do
    if child:IsA("BoolValue") then
        if child.Name == "Forced" then
            u1 = child.Value;
        elseif child.Name == "DisableGroupCheck" then
            u2 = not child.Value;
        end;
    end;
end;

local function retry(p6, p7) -- Line: 71
    for i = 1, p6 do
        local success, result = pcall(p7);

        if success then
            return result;
        end;

        task.wait(i / 2);
        local _ = i;
    end;
end;

local u8 = {};
local u9 = {};

local function getPolicyActive(u10) -- Line: 85
    -- upvalues: u8 (copy), u1 (ref), retry (copy), PolicyService (copy), u2 (ref), Players (copy), u9 (copy)
    if u8[u10] == nil then
        local v11;

        if u1 then
            v11 = true;
        else
            local v12 = retry(3, function() -- Line: 95
                -- upvalues: PolicyService (ref), u10 (copy)
                return PolicyService:GetPolicyInfoForPlayerAsync(u10).IsSubjectToChinaPolicies;
            end);
            v11 = u2 and not (v12 or (u10.UserId <= 0 or not retry(3, function() -- Line: 101
                -- upvalues: u10 (copy)
                return u10:IsInGroup(9170755);
            end))) and true or v12;
        end;

        if u10.Parent == Players then
            if v11 == nil then
                u8[u10] = false;
            else
                u8[u10] = v11;
            end;

            u9[u10] = v11 == nil;
        end;
    end;

    return u8[u10], u9[u10];
end;

Players.PlayerRemoving:Connect(function(p13) -- Line: 135
    -- upvalues: u8 (copy), u9 (copy)
    u8[p13] = nil;
    u9[p13] = nil;
end);
local u14;

if RunService:IsServer() then
    u14 = u1;

    if u14 then
        u4 = true;
    else
        local u15 = nil;
        u15 = Players.PlayerAdded:Connect(function(p16) -- Line: 150, Name: onPlayerAdded
            -- upvalues: u15 (ref), u14 (ref), u3 (ref), getPolicyActive (copy), u4 (ref), BindableEvent (copy), BindableEvent2 (copy)
            if not u15 then
                return;
            end;

            u15:Disconnect();
            u15 = nil;
            local v17, v18 = getPolicyActive(p16);
            u14 = v17;
            u3 = v18;
            u4 = true;

            if u14 then
                BindableEvent:Fire(u14, u3);
            end;

            BindableEvent2:Fire(u14, u3);
        end);

        if #Players:GetPlayers() > 0 then
            local v19 = Players:GetPlayers()[1];

            if u15 then
                u15:Disconnect();
                u15 = nil;
                local v20, v21 = getPolicyActive(v19);
                u14 = v20;
                u3 = v21;
                u4 = true;

                if u14 then
                    BindableEvent:Fire(u14, u3);
                end;

                BindableEvent2:Fire(u14, u3);
            end;
        end;
    end;
else
    u14, u3 = getPolicyActive(Players.LocalPlayer);
    u4 = true;
end;

function v5.IsActive(p22) -- Line: 193
    -- upvalues: u14 (ref), u3 (ref)
    return u14, u3;
end;

function v5.IsReady(p23) -- Line: 198
    -- upvalues: u4 (ref)
    return u4;
end;

function v5.WaitForReady(p24) -- Line: 203
    -- upvalues: u4 (ref), u14 (ref), u3 (ref), BindableEvent2 (copy)
    if u4 then
        return u14, u3;
    end;

    return BindableEvent2.Event:Wait();
end;

v5.Changed = BindableEvent.Event;

function v5.IsActiveForPlayer(p25, p26) -- Line: 217
    -- upvalues: getPolicyActive (copy)
    if typeof(p26) ~= "Instance" or not p26:IsA("Player") then
        error("bad argument #1 to \'IsActiveForPlayer\' (Player expected, got " .. typeof(p26) .. ")", 2);
    end;

    return getPolicyActive(p26);
end;

return v5;