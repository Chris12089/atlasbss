-- Decompiled with Potassium's decompiler.

local u1 = {};
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local MonsterTypes = require(game.ReplicatedStorage.MonsterTypes);
local TimeString = require(game.ReplicatedStorage.TimeString);
ClientStatCache:OnRefresh(function() -- Line: 11
    -- upvalues: u1 (copy)
    u1.Init();
end);
local v2 = game:GetService("ReplicatedStorage"):WaitForChild("TimerGui"):Clone();
local MonsterSpawners = game:GetService("Workspace"):WaitForChild("MonsterSpawners");
local u3 = {};
local u4 = {};
local u5 = {};
local u6 = {};
local u7 = {};

for _, child in ipairs(MonsterSpawners:GetChildren()) do
    local TimerAttachment = child:FindFirstChild("TimerAttachment");

    if TimerAttachment == nil then
        TimerAttachment = Instance.new("Attachment");
        TimerAttachment.Parent = child;
        TimerAttachment.Position = Vector3.new(0, 10, 0);
    end;

    local v8 = v2:Clone();
    v8.Parent = TimerAttachment;
    v8.TimerLabel.Visible = false;
    u3[child.Name] = v8.TimerLabel;
    u4[child.Name] = MonsterTypes.Get(child.MonsterType.Value).Stats.RespawnCooldown;
    u5[child.Name] = child.MonsterType.Value;
    table.insert(u6, child.Name);
end;

local u9 = 0;

function u1.SetCooldownReduction(p10) -- Line: 56
    -- upvalues: u9 (ref), u1 (copy)
    if u9 == p10 then
        return;
    end;

    u9 = p10;
    u1.Init();
end;

function u1.UpdateSpawner(p11) -- Line: 65
    -- upvalues: u3 (copy), ClientStatCache (copy), u4 (copy), u9 (ref), TimeString (copy), u5 (copy), u7 (ref)
    local v12 = u3[p11];
    local v13 = ClientStatCache:Get({ "MonsterTimes", p11 });
    local v14 = require(game.ReplicatedStorage.OsTime)();
    local math_floor_ret = math.floor(v14);
    local v15 = u4[p11];

    if u9 > 0 then
        v15 = v15 * (1 - u9);
    end;

    local v16 = math_floor_ret - (v13 == nil and 0 or v13);

    if v15 <= v16 then
        v12.Visible = false;

        return false;
    end;

    local v17 = TimeString(v15 - v16);
    local v18 = u5[p11] .. ": " .. v17;
    v12.Visible = true;
    v12.Text = v18;
    local v19 = false;

    for _, v in ipairs(u7) do
        if v == p11 then
            v19 = true;
            break;
        end;
    end;

    if not v19 then
        table.insert(u7, p11);
    end;

    return true;
end;

function u1.Update() -- Line: 114
    -- upvalues: u7 (ref), u1 (copy)
    local v20 = u7;
    u7 = {};

    for _, v in ipairs(v20) do
        u1.UpdateSpawner(v);
    end;
end;

function u1.Init() -- Line: 124
    -- upvalues: u6 (copy), u1 (copy)
    for _, v in ipairs(u6) do
        u1.UpdateSpawner(v);
    end;
end;

return u1;