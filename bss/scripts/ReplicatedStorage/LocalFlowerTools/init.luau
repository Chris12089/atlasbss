-- Decompiled with Potassium's decompiler.

local u1 = {
    Initiated = false
};
local u2 = nil;
local u3 = nil;
local u4 = nil;
local OsTime = require(game.ReplicatedStorage.OsTime);

function u1.Init() -- Line: 25
    -- upvalues: u1 (copy), u2 (ref), u3 (ref), u4 (ref)
    if u1.Initiated then
        return;
    end;

    u2 = {};
    u3 = {};
    u4 = {};
    local Children = game.Workspace:WaitForChild("FlowerZones"):getChildren();
    game.Workspace:WaitForChild("Flowers");

    for _, v in ipairs(Children) do
        local ID = v:FindFirstChild("ID");

        if not ID then
            error("no id ref for flower zone " .. v.Name);
        end;

        local Value = ID.Value;

        if u3[Value] ~= nil then
            error("flower zone id " .. Value .. " assigned to multiple zones");
        end;

        local v5 = {
            ID = Value,
            SourceRect = v,
            Name = v.Name,
            ShortName = v.ShortName.Value
        };
        u3[Value] = v5;
        u4[v.Name] = v5;
        table.insert(u2, v5);
    end;

    u1.Initiated = true;
end;

function u1.FetchStamp(p6, p7, p8, p9, p10) -- Line: 229
end;

local u11 = {};

function u1.GetZone(p12) -- Line: 238
    -- upvalues: u4 (ref)
    if u4 then
        return u4[p12];
    end;

    return nil;
end;

function u1.GetZones() -- Line: 245
    -- upvalues: u1 (copy), u4 (ref)
    if not u1.Initiated then
        u1.Init();
    end;

    return u4;
end;

function u1.UpdateFieldBoostParticles() -- Line: 254
    -- upvalues: u1 (copy), u2 (ref), u11 (ref), OsTime (copy)
    u1.Init();
    local BuffTile = require(game.ReplicatedStorage.Gui.TileDisplay.BuffTile);
    require(game.ReplicatedStorage.ClientStatCache):Get();
    local v13 = (1 / 0);
    local u14 = {};

    for _, v in ipairs(u2) do
        local BuffInfo, v15 = BuffTile.GetBuffInfo(v.Name .. " Boost");
        local v16 = u11[v];

        if BuffInfo then
            if not v16 then
                v16 = {
                    Stacks = nil,
                    Particles = script.BoostSparkles:Clone(),
                    StartTime = BuffInfo
                };
                v16.Particles.Parent = v.SourceRect;
            end;

            local v17 = v15 or 1;

            if v16.Stacks ~= v17 then
                v16.Stacks = v17;
                v16.Particles.Rate = 200 + 150 * (v16.Stacks - 1);
                local v18 = (v17 - 1) / 2;
                v16.Particles.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2, 0.1), NumberSequenceKeypoint.new(1, 0.4 + 0.4 * v18, 0.2 + 0.4 * v18) });
            end;

            v16.Particles.Enabled = true;
            v16.StartTime = BuffInfo;
            v13 = math.min(BuffInfo, v13);
            u14[v] = v16;
        elseif v16 then
            v16.Particles.Enabled = false;
        end;
    end;

    u11 = u14;

    if v13 < (1 / 0) then
        local _ = v13 + 900;
        local v19 = v13 - OsTime();
        local math_max_ret = math.max(0, v19);
        task.spawn(function() -- Line: 326
            -- upvalues: math_max_ret (ref), u11 (ref), u14 (copy), u1 (ref)
            task.wait(math_max_ret);

            if u11 ~= u14 then
                return;
            end;

            u1.UpdateFieldBoostParticles();
        end);
    end;
end;

return u1;