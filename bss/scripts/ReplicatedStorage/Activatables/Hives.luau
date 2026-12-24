-- Decompiled with Potassium's decompiler.

local IsHiveHub = require(game.ReplicatedFirst.PlaceInfo).IsHiveHub;

local function hivePhase(p1) -- Line: 5
    local Honeycomb = p1:FindFirstChild("Honeycomb");

    if not (Honeycomb and Honeycomb.Value) then
        return "Hiveless";
    end;

    local Value = Honeycomb.Value;
    local v2 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local EggUses = v2.Totals.EggUses;
    local v3 = false;

    if EggUses then
        for _, v in pairs(EggUses) do
            if v > 0 then
                v3 = true;
                break;
            end;
        end;
    end;

    return not v3 and "Beeless" or (v2.Pollen <= 0 and not v2.HiveBalloon and "Pollenless" or Value:WaitForChild("Phase").Value);
end;

local function nearHive(p4, p5, p6, p7) -- Line: 51
    local Platform = p4:FindFirstChild("Platform");

    if not Platform then
        return false;
    end;

    local Position = Platform.Position;

    if Position.Y > p6 or p6 >= Position.Y + 40 then
        return false;
    end;

    local v8 = Vector2.new(Position.X, Position.Z) - Vector2.new(p5, p7);

    return v8:Dot(v8) <= 100;
end;

local function _buttonTextOtherPlayerHive(p9, p10, p11) -- Line: 67
    local TradeRequestGui = require(game.ReplicatedStorage.Gui.TradeRequestGui);

    if TradeRequestGui.SentRequestTo(p9) then
        return "Trade Request Sent...", nil, true;
    end;

    if not TradeRequestGui.PlayerCanTrade(p9) then
        return p9.Name .. " has not Unlocked Trading", "Red", true;
    end;

    if TradeRequestGui.PlayerEnabledRequests(p9) then
        return "Send Trade Request to " .. p9.Name;
    end;

    return p9.Name .. " has Disabled Trade Requests", "Red", true;
end;

local function _buttonEffectOtherPlayer(p12, p13, p14) -- Line: 88
    require(game.ReplicatedStorage.Gui.TradeRequestGui).SendTradeRequest(p12);
end;

return {
    Search = function(p15) -- Line: 113, Name: Search
        -- upvalues: nearHive (copy)
        local Character = p15.Character;

        if Character == nil then
            return nil;
        end;

        local Position = Character.PrimaryPart.Position;
        local X = Position.X;
        local Y = Position.Y;
        local Z = Position.Z;
        local Children = game.Workspace:WaitForChild("HivePlatforms"):GetChildren();

        for _, v in ipairs(Children) do
            if nearHive(v, X, Y, Z) then
                return v;
            end;
        end;

        return nil;
    end,

    ButtonText = function(p16, p17) -- Line: 159, Name: ButtonText
        -- upvalues: _buttonTextOtherPlayerHive (copy), hivePhase (copy), IsHiveHub (copy)
        local PlayerRef = p17:FindFirstChild("PlayerRef");

        if PlayerRef and (PlayerRef.Value and PlayerRef.Value ~= p16) then
            return _buttonTextOtherPlayerHive(PlayerRef.Value, p17, p16);
        end;

        local v18 = hivePhase(p16);

        if v18 == "Hiveless" then
            return "Claim Hive";
        end;

        if IsHiveHub then
            return "";
        end;

        if not PlayerRef or PlayerRef.Value ~= p16 then
            return "";
        end;

        if v18 == "Beeless" then
            return "Open the Egg Menu and Drag an Egg to the Honeycomb", nil, true;
        end;

        if v18 == "Pollenless" then
            return "To Make Honey, Collect Pollen From Flower Fields", nil, true;
        end;

        if v18 == "Idle" then
            return "Make Honey";
        end;

        return "Stop Making Honey", "Red";
    end,

    ButtonEffect = function(p19, p20) -- Line: 191, Name: ButtonEffect
        -- upvalues: _buttonEffectOtherPlayer (copy), hivePhase (copy), IsHiveHub (copy)
        local PlayerRef = p20:FindFirstChild("PlayerRef");

        if PlayerRef and (PlayerRef.Value and PlayerRef.Value ~= p19) then
            return _buttonEffectOtherPlayer(PlayerRef.Value, p20, p19);
        end;

        local v21 = hivePhase(p19);

        if v21 == "Beeless" or v21 == "Pollenless" then
            return;
        end;

        local Value = p20.Hive.Value.HiveID.Value;
        local Events = require(game.ReplicatedStorage.Events);

        if v21 == "Hiveless" then
            Events.ClientCall("ClaimHive", Value);

            return;
        end;

        if IsHiveHub then
            return nil;
        end;

        if not PlayerRef or PlayerRef.Value ~= p19 then
            return "";
        end;

        Events.ClientCall("PlayerHiveCommand", "ToggleHoneyMaking");
    end
};