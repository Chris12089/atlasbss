-- Decompiled with Potassium's decompiler.

local u1 = {};
local Backpacks = require(game.ReplicatedStorage.Backpacks);
local Events = require(game.ReplicatedStorage.Events);
local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
local ParticleTools = require(game.ReplicatedStorage.ParticleTools);
local StatTools = require(game.ReplicatedStorage.StatTools);
local u2 = require(game.ReplicatedStorage.Utils.KeyCompressor).New({
    Category = "C",
    Amount = "A",
    RawAmount = "R",
    Goo = "G",
    Color = "L",
    Crit = "I",
    SuperCrit = "!",
    Pos = "P",
    StrideIndex = "X",
    Zone = "Z",
    Alert = "T",
    Logged = "D",
    Source = "S",
    CachedAmount = "H",
    VisibleAmount = "v",
    OldStride = "O",
    Tags = "t",
    Tag = "g",
    BufferMsg = "B",
    Converted = "c",
    BoostingChallenge = "n"
});

local function statsBackpack(p3) -- Line: 83
    return p3.EquippedBackpack;
end;

local function statsCapacity(p4) -- Line: 90
    -- upvalues: Backpacks (copy)
    local EquippedBackpack = p4.EquippedBackpack;

    return not Backpacks.Exists(EquippedBackpack) and 0 or Backpacks.GetStat(EquippedBackpack, "Capacity");
end;

function u1.Exists(p5, p6) -- Line: 119
    local Amount = p5.Amount;

    if Amount then
        Amount = Amount >= 0;
    end;

    return Amount;
end;

function u1.PlayerHas(p7, p8) -- Line: 132
    -- upvalues: u1 (copy)
    if u1.Exists(p7) then
        return p8.Pollen >= p7.Amount;
    end;

    return false;
end;

function u1.CanGive(p9, p10) -- Line: 140
    -- upvalues: u1 (copy)
    return u1.Exists(p9) and true or false;
end;

function u1.GetCost(p11, p12) -- Line: 151
    return nil;
end;

function u1.Title(p13) -- Line: 156
    -- upvalues: u1 (copy), NumberCommas (copy)
    if not u1.Exists(p13) then
        return nil;
    end;

    local v14 = NumberCommas(p13.RawAmount or p13.VisibleAmount or (p13.Amount or 0)) .. " ";

    if p13.Color then
        v14 = v14 .. p13.Color .. " ";
    end;

    return v14 .. "Pollen";
end;

function u1.Description(p15, p16) -- Line: 175
    -- upvalues: u1 (copy)
    if u1.Exists(p15) then
        return (p15.RawAmount or (p15.VisibleAmount or p15.Amount or 0)) .. " Pollen";
    end;

    return nil;
end;

local function updateLeaderstat(p17, p18) -- Line: 182
    if p18 ~= nil then
        local CoreStats = p18:WaitForChild("CoreStats", 4);

        if not CoreStats then
            return;
        end;

        local Pollen = CoreStats:FindFirstChild("Pollen");

        if Pollen then
            Pollen.Value = p17.Pollen;
        end;
    end;
end;

local function _incrementPollenTotals(p19, p20, p21, p22, p23) -- Line: 192
    p19.All = p19.All + p22;

    if p23 then
        p20.All = p20.All + p23;
    end;

    if p21.Color ~= nil then
        p19.Colors[p21.Color] = (p19.Colors[p21.Color] or 0) + p22;

        if p23 then
            p20.Colors[p21.Color] = p20.Colors[p21.Color] + p23;
        end;
    end;

    if p21.Zone ~= nil then
        local Zone = p21.Zone;
        local v24 = p19.Zones[Zone];
        p19.Zones[Zone] = (v24 == nil and 0 or v24) + p22;

        if p23 then
            local v25 = p20.Zones[Zone];
            local v26 = (v25 == nil and 0 or v25) + p23;
            p20.Zones[Zone] = v26;

            if Zone == "Hub Field" then
                p20.Zones["Hive Hub"] = v26;
            end;
        end;

        if p21.Color ~= nil then
            local v27 = p19.ZoneColors[Zone];

            if not v27 then
                v27 = {
                    Red = 0,
                    White = 0,
                    Blue = 0
                };
                p19.ZoneColors[Zone] = v27;
            end;

            v27[p21.Color] = v27[p21.Color] + p22;
        end;
    end;

    local ByTag = p19.ByTag;
    local v28 = p21.Tags or p21.Tag;

    if not v28 then
        ByTag.Tagless = (ByTag.Tagless or 0) + p22;

        return;
    end;

    if type(v28) == "string" then
        ByTag[v28] = (ByTag[v28] or 0) + p22;

        return;
    end;

    for _, v in pairs(v28) do
        ByTag[v] = (ByTag[v] or 0) + p22;
    end;
end;

function u1.Give(p29, p30, p31) -- Line: 268
    -- upvalues: u2 (copy), u1 (copy), StatTools (copy), _incrementPollenTotals (copy), Events (copy), ParticleTools (copy), AlertBoxes (copy)
    if not p31 then
        p29 = u2:Uncompress(p29);
    end;

    if not u1.Exists(p29) then
        return false;
    end;

    local Amount = p29.Amount;
    p30.Pollen = math.max(0, p30.Pollen + Amount);

    if p29.Converted then
        local Pollen = p30.Totals.Pollen;
        Pollen.Converted = Pollen.Converted + p29.Converted;

        if p29.BoostingChallenge or StatTools.IsInBoostingChallenge(p30) then
            local ChallengePollen = p30.Totals.ChallengePollen;
            ChallengePollen.Converted = ChallengePollen.Converted + p29.Converted;
        end;
    end;

    if not p29.IgnoreTotals then
        if p29.RawAmount then
            Amount = p29.RawAmount;
        end;

        local v32;

        if p29.Goo then
            v32 = p29.Goo;
        else
            v32 = nil;
        end;

        _incrementPollenTotals(p30.Totals.Pollen, p30.Totals.Goo, p29, Amount, v32);

        if p29.BoostingChallenge or StatTools.IsInBoostingChallenge(p30) then
            _incrementPollenTotals(p30.Totals.ChallengePollen, p30.Totals.ChallengeGoo, p29, Amount, v32);
        end;
    end;

    if not p29.Mute then
        if p31 then
            if p31 ~= nil then
                local CoreStats = p31:WaitForChild("CoreStats", 4);
                local v33 = CoreStats and CoreStats:FindFirstChild("Pollen");

                if v33 then
                    v33.Value = p30.Pollen;
                end;
            end;

            local v34 = u2:Compress(p29);
            Events.ServerCall("ServerItemPackEvent", p31, "Give", v34);
        else
            local PollenPopUps = p30.Settings.PollenPopUps;

            if PollenPopUps == nil and true or PollenPopUps then
                ParticleTools:MakePollenText(p29);
            end;

            if p29.Alert then
                local v35 = p29.Logged == nil and true or p29.Logged == true;
                local v36 = p29.VisibleSource or p29.Source;

                if v36 and p29.BufferMsg then
                    AlertBoxes:PushBufferedQuantity("Pollen", p29.Amount, v36, v35, "Pollen");
                else
                    local v37 = "+" .. u1.Title(p29);

                    if v36 and not p29.SilenceSource then
                        v37 = v37 .. " (from " .. v36 .. ")";
                    end;

                    AlertBoxes:Push(v37, nil, nil, not v35, false);
                end;
            end;
        end;
    end;

    if not p31 then
        require(game.ReplicatedStorage.Gui.QuestMenu).Update();
        require(game.ReplicatedStorage.Gui.BadgeMenu).Update();
    end;

    return true;
end;

function u1.Take(p38, p39, p40) -- Line: 425
    -- upvalues: u1 (copy), Events (copy)
    if not u1.PlayerHas(p38, p39) then
        return false;
    end;

    p39.Pollen = math.max(0, p39.Pollen - p38.Amount);

    if p38.Converted then
        p39.Totals.Pollen.Converted = p39.Totals.Pollen.Converted + p38.Amount;

        if not p40 then
            require(game.ReplicatedStorage.Gui.QuestMenu).Update();
        end;
    end;

    if p40 and p40 ~= nil then
        local CoreStats = p40:WaitForChild("CoreStats", 4);
        local v41 = CoreStats and CoreStats:FindFirstChild("Pollen");

        if v41 then
            v41.Value = p39.Pollen;
        end;
    end;

    if not p38.Mute and p40 then
        Events.ServerCall("ServerItemPackEvent", p40, "Take", p38);
    end;

    return true;
end;

return u1;