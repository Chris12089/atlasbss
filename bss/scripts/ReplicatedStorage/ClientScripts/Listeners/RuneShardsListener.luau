-- Decompiled with Potassium's decompiler.

local v1 = {};
local Events = require(game.ReplicatedStorage.Events);
local u2 = false;

local function onEvent(p3, u4, u5) -- Line: 37
    -- upvalues: u2 (ref), Events (copy)
    if p3 == "Animate" then
        local success, result = pcall(function() -- Line: 42
            -- upvalues: u4 (copy)
            require(game.ReplicatedStorage.RuneShardsFX).Play(u4);
        end);

        if not success then
            warn("RuneShardsListener: the animation was not played (" .. tostring(result) .. ")");
        end;

        return;
    end;

    if p3 == "StopAnimation" then
        pcall(function() -- Line: 53
            require(game.ReplicatedStorage.RuneShardsFX).StopAll();
        end);

        return;
    end;

    if p3 == "Ready" then
        local v6 = require(game.ReplicatedStorage.PlayerActives).Get("Rune Shards");

        if v6 then
            v6.LastUseTime = 0;

            if v6.Tile then
                v6.Tile:Refresh();
            end;
        end;

        return;
    end;

    if p3 ~= "Ask" then
        return;
    end;

    if type(u4) ~= "string" or type(u5) ~= "string" then
        return;
    end;

    if u2 then
        return;
    end;

    u2 = true;
    local success, result = pcall(function() -- Line: 78
        -- upvalues: u5 (copy)
        return require(game.ReplicatedStorage.Gui.QuestionBox).Ask((string.sub(u5, 1, 80)));
    end);
    u2 = false;

    if success and result == true then
        Events.ClientCall("RuneShardsEvent", "Confirm", u4);
    end;
end;

local success, result = pcall(function() -- Line: 94
    -- upvalues: Events (copy), onEvent (copy)
    Events.ClientListen("RuneShardsEvent", onEvent);
end);

if not success then
    warn("RuneShardsListener: not listening for the question (" .. tostring(result) .. ")");
end;

task.defer(function() -- Line: 105
    pcall(function() -- Line: 106
        require(game.ReplicatedStorage.RuneShardsFX).Prepare();
    end);
end);

return v1;