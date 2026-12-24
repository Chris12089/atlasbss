-- Decompiled with Potassium's decompiler.

local u1 = {};
local Events = require(game.ReplicatedStorage.Events);
local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
local StatTools = require(game.ReplicatedStorage.StatTools);
local ParticleTools = require(game.ReplicatedStorage.ParticleTools);
local u2 = require(game.ReplicatedStorage.Utils.KeyCompressor).New({
    Category = "C",
    Amount = "A",
    Pos = "P",
    Part = "T",
    Mute = "M",
    Source = "S",
    VisibleSource = "V",
    BufferMsg = "B",
    Conversion = "N",
    Alert = "R",
    Logged = "L",
    Unfarmed = "f",
    BoostingChallenge = "g"
});

function u1.Exists(p3) -- Line: 38
    return p3.Amount >= 0;
end;

function u1.PlayerHas(p4, p5) -- Line: 43
    -- upvalues: u1 (copy)
    if u1.Exists(p4) then
        return p5.Honey >= p4.Amount;
    end;

    return false;
end;

function u1.CanGive(p6, p7) -- Line: 50
    return true;
end;

function u1.GetCost(p8, p9) -- Line: 54
    return nil;
end;

function u1.CanPurchase(p10) -- Line: 58
    return false;
end;

function u1.Title(p11) -- Line: 62
    -- upvalues: u1 (copy)
    if u1.Exists(p11) then
        return p11.Amount .. " Honey";
    end;

    return nil;
end;

function u1.Description(p12) -- Line: 68
    -- upvalues: u1 (copy)
    if not u1.Exists(p12) then
        return nil;
    end;

    local Amount = p12.Amount;
    local v13;

    if Amount < 999999999 then
        v13 = require(game.ReplicatedStorage.NumberCommas)("" .. Amount);
    else
        v13 = require(game.ReplicatedStorage.Utils.MoneyLib).NumToString(Amount);
    end;

    return v13 .. " Honey";
end;

function u1.NumericDescription(p14) -- Line: 94
    -- upvalues: u1 (copy)
    return u1.Description(p14);
end;

local function updateLeaderstat(p15, p16) -- Line: 103
    if p16 ~= nil then
        local CoreStats = p16:WaitForChild("CoreStats", 2);

        if not CoreStats then
            return;
        end;

        local Honey = CoreStats:FindFirstChild("Honey");

        if Honey ~= nil then
            Honey.Value = math.floor(p15.Honey);
        end;
    end;
end;

function u1.Give(p17, p18, p19) -- Line: 116
    -- upvalues: u2 (copy), u1 (copy), StatTools (copy), Events (copy), ParticleTools (copy), AlertBoxes (copy)
    if not p19 then
        p17 = u2:Uncompress(p17);
    end;

    if not u1.Exists(p17) then
        return false;
    end;

    local v20 = true;
    local v21;

    if p17.IgnoreTotals then
        v21 = v20;
    else
        p18.Totals.Honey = p18.Totals.Honey + p17.Amount;

        if p17.Unfarmed then
            v21 = v20;
        else
            if p17.BoostingChallenge then
                v21 = false;
            else
                local v22;
                v22, v21 = StatTools.IsInBoostingChallenge(p18);

                if not v22 then
                    v21 = v20;
                end;
            end;

            if p17.BoostingChallenge or StatTools.IsInBoostingChallenge(p18) then
                p18.Totals.ChallengeHoney = (p18.Totals.ChallengeHoney or 0) + p17.Amount;
            else
                local Totals = p18.Totals;
                Totals.FarmedHoney = Totals.FarmedHoney + p17.Amount;
            end;
        end;
    end;

    if v21 then
        p18.Honey = p18.Honey + p17.Amount;
    end;

    if not p17.Mute then
        if p19 then
            local v23 = p19 ~= nil and p19:WaitForChild("CoreStats", 2);

            if v23 then
                local Honey = v23:FindFirstChild("Honey");

                if Honey ~= nil then
                    Honey.Value = math.floor(p18.Honey);
                end;
            end;

            local v24 = u2:Compress(p17);
            Events.ServerCall("ServerItemPackEvent", p19, "Give", v24);
        elseif p17.Amount > 0 then
            local PollenPopUps = p18.Settings.PollenPopUps;

            if PollenPopUps == nil and true or PollenPopUps then
                ParticleTools:MakeHoneyText(p17);
            end;

            if p17.Alert then
                local v25 = p17.Conversion and "⇄" or "+";

                if p17.BufferMsg then
                    AlertBoxes:PushBufferedQuantity("Honey", p17.Amount, p17.Source or p17.VisibleSource, p17.Logged, nil, v25);
                else
                    local Amount = p17.Amount;

                    if p17.Amount >= 1000 then
                        Amount = require(game.ReplicatedStorage.NumberCommas)(Amount);
                    end;

                    local v26 = v25 .. Amount .. " Honey";

                    if p17.Source then
                        v26 = v26 .. " (from " .. p17.Source .. ")";
                    end;

                    AlertBoxes:Push(v26, nil, nil, not p17.Logged);
                end;
            end;

            require(game.ReplicatedStorage.Gui.BadgeMenu).Update();
        end;
    end;

    return true;
end;

function u1.Icon(p27) -- Line: 268
    return script:FindFirstChild("HoneyIcon").Texture;
end;

function u1.Take(p28, p29, p30) -- Line: 274
    -- upvalues: u1 (copy), Events (copy), AlertBoxes (copy)
    if not u1.PlayerHas(p28, p29) then
        return false;
    end;

    local Honey = p29.Honey;
    local Amount = p28.Amount;
    local v31 = Honey - Amount;

    if Honey == v31 and Amount > 0 then
        if Amount < 1 then
            Amount = 1;
        end;

        while Honey == v31 do
            Amount = Amount * 2;
            v31 = Honey - Amount;
        end;
    end;

    p29.Honey = v31;
    local v32 = p30 and p30 ~= nil and p30:WaitForChild("CoreStats", 2);

    if v32 then
        local Honey2 = v32:FindFirstChild("Honey");

        if Honey2 ~= nil then
            Honey2.Value = math.floor(p29.Honey);
        end;
    end;

    if not p28.Mute then
        if p30 then
            Events.ServerCall("ServerItemPackEvent", p30, "Take", p28);
        elseif p28.Alert then
            local Amount2 = p28.Amount;

            if p28.Amount >= 1000 then
                Amount2 = require(game.ReplicatedStorage.NumberCommas)(Amount2);
            end;

            local v33 = "-" .. Amount2 .. " Honey";

            if p28.Source then
                v33 = v33 .. " (from " .. p28.Source .. ")";
            end;

            AlertBoxes:Push(v33, nil, nil, not p28.Logged, false);
        end;
    end;

    return true;
end;

return u1;