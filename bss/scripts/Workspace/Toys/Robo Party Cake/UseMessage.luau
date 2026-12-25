-- Decompiled with Potassium's decompiler.

return function() -- Line: 11, Name: getMsg
    local Requirements = require(script.Parent.Requirements);
    local ClientStatTools = require(game.ReplicatedStorage.ClientStatTools);

    if not ClientStatTools.CheckReqs(Requirements) then
        return "Is this unsightly scaffolding supposed to be celebrating something?", "Red", true, true;
    end;

    local Cache = ClientStatTools.GetCache();
    local v1 = 1;

    if Cache.MiscInfo.RoboInvasions then
        local RoboPartyInvasion = Cache.MiscInfo.RoboInvasions.RoboPartyInvasion;
        v1 = RoboPartyInvasion and (RoboPartyInvasion.Rank or 1) or v1;
    end;

    return "Serve up a Robo Party\n(Rank " .. v1 .. ")", nil, nil, false;
end;