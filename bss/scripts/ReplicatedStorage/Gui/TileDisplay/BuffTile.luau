-- Decompiled with Potassium's decompiler.

local u1 = {};
local Tiles = require(game.ReplicatedStorage.Gui.Tiles);
local OsTime = require(game.ReplicatedStorage.OsTime);
local Buffs = require(game.ReplicatedStorage.Buffs);
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u29 = {
    SetCombo = function(p5, p6) -- Line: 26
        local v7 = p6 == nil and 1 or p6;
        p5.Combo = v7;

        if not p5.BuffDef.DisplayAsPercent then
            if v7 > 1 then
                p5:SetText("x" .. v7);

                return;
            end;

            p5:SetText("");

            return;
        end;

        local v8 = math.clamp(v7 / p5.BuffDef.MaxCombo, 0, 1) * 100;
        local math_floor_ret = math.floor(v8);
        local v9 = math.max(1, math_floor_ret) .. "%";
        p5.Combo = v7;
        p5:SetText(v9);
    end,

    UpdateScalingText = function(p10) -- Line: 51
        if p10.BuffDef.HideText then
            return;
        end;

        local ScalingMod = p10.ScalingMod;
        ScalingMod.Start = p10.TimerStart;
        ScalingMod.Dur = p10.TimerDur;
        local StatModifiers = require(game.ReplicatedStorage.StatModifiers);
        local v11 = nil;

        if p10.BuffDef.ShowTimePercentText then
            local v12 = StatModifiers.ResolveModDurPercentRemaining(ScalingMod) * 100;
            local v13 = math.floor(v12) + 1;
            v11 = tostring(v13) .. "%";
        else
            local v14 = StatModifiers.ResolveModValue(ScalingMod);

            if ScalingMod.Op == "Add" then
                if p10.BuffDef.DisplayAsPercent then
                    if type(v14) == "number" then
                        v14 = math.floor(v14 * 100 + 0.5);
                    end;

                    v11 = "+" .. tostring(v14) .. "%";
                else
                    if type(v14) == "number" then
                        v14 = math.floor(v14 * 100 + 0.5) / 100;
                    end;

                    v11 = "+" .. tostring(v14);
                end;
            elseif ScalingMod.Op == "Mul" then
                if type(v14) == "number" then
                    v14 = math.floor(v14 * 100 + 0.5) / 100;
                end;

                local v15 = tostring(v14);
                local string_len_ret = string.len(v15);

                if string_len_ret == 1 then
                    v15 = v15 .. ".";
                elseif string_len_ret == 0 then
                    v15 = "0.";
                end;

                while string.len(v15) < 4 do
                    v15 = v15 .. "0";
                end;

                v11 = "x" .. v15;
            end;
        end;

        p10:SetText(v11);
    end,

    SetBuffTimer = function(u16, p17, p18) -- Line: 152
        u16:SetTimer(p17, p18);

        if u16.BuffDef.ShowTimerText then
            return;
        end;

        if u16.ScalingMod and not u16.StartedScalingTextThread then
            u16.StartedScalingTextThread = true;
            task.spawn(function() -- Line: 172
                -- upvalues: u16 (copy)
                task.wait();

                while u16.Alive do
                    u16:UpdateScalingText();
                    task.wait(0.1);
                end;
            end);
        end;
    end,

    SetCount = function(p19, p20) -- Line: 187
        p19:SetText(p20);
    end,

    Update = function(p21, p22, p23, p24, p25, p26) -- Line: 208
        -- upvalues: Buffs (copy)
        local v27 = Buffs.Get(p22);
        local v28 = p25 == nil and 1 or p25;

        if v27.Stack == "Combo" then
            p26 = v27.Mods;
        end;

        p21.Buff = p22;
        p21.BuffDef = v27;
        p21.Tag = p22;
        p21.Mods = p26;

        if p26 and (#p26 > 0 and p26[1].ScaleWithDur) then
            p21.ScalingMod = p26[1];
        end;

        if p21.Grid then
            p21:SetBuffTimer(p23, p24);
        else
            p21.TimerStart = p23;
            p21.TimerDur = p24;
        end;

        p21:SetBackgroundColor(v27.Color or Color3.fromRGB(255, 255, 0));

        if not p21.ScalingMod then
            if v27.VisualCount then
                p21:SetCount(v27.VisualCount);
            else
                p21:SetCombo(v28);
            end;
        end;

        if v27.IconColor then
            p21:SetIconColor(v27.IconColor);
        end;

        if v27.BackgroundTransparency then
            p21:SetBackgroundTransparency(v27.BackgroundTransparency);
        end;

        p21:SetIconImage(v27.Icon);
    end
};

function u1.New(p30, p31, p32, p33, p34, p35) -- Line: 279
    -- upvalues: Buffs (copy), Tiles (copy), u29 (copy), OsTime (copy)
    local v36 = Buffs.Get(p30);

    if not v36 then
        return nil;
    end;

    if v36.VariableDur then
        p32 = p34[1].Dur;
    end;

    if v36.VisualCombo then
        for _, v in ipairs(p34) do
            if v.VisualCombo then
                p33 = v.VisualCombo;
                break;
            end;
        end;
    end;

    if v36.ModSorter then
        table.sort(p34, v36.ModSorter);
    end;

    local u37 = Tiles.NewTile();
    u37.BuffDef = v36;
    u37.Tags = p35;

    for i, v in pairs(u29) do
        u37[i] = v;
    end;

    u37:Update(p30, p31, p32, p33, p34);
    u37:SetMouseoverDesc(function() -- Line: 325
        -- upvalues: u37 (copy), Buffs (ref), OsTime (ref)
        if u37.Mods then
            for _, v in ipairs(u37.Mods) do
                v.Start = u37.TimerStart;
                v.Dur = u37.TimerDur;
            end;
        end;

        local Desc = Buffs.GetDesc(u37.Buff, u37.Combo, nil, u37.Mods);

        if Desc then
            local success, result = pcall(function() -- Line: 338
                -- upvalues: u37 (ref)
                return require(game.ReplicatedStorage.HiveCombos).GetBuffStatLines(u37.Buff, u37.Combo);
            end);

            if success and result then
                Desc = Desc .. "\n" .. result;
            end;
        end;

        if u37.TimerStart and u37.TimerDur then
            local TimerDur = u37.TimerDur;
            local v38 = OsTime();
            local v39 = TimerDur - (math.floor(v38) - u37.TimerStart);
            Desc = Desc .. "\n" .. require(game.ReplicatedStorage.TimeString)(v39);
        end;

        return Desc;
    end);

    return u37;
end;

function u1.RegisterListeners(u40, u41, p42) -- Line: 379
    -- upvalues: u2 (ref), u3 (ref), u4 (ref), Buffs (copy), u1 (copy), OsTime (copy)
    local Events = require(game.ReplicatedStorage.Events);
    u2 = u40;
    u3 = u41;
    u4 = p42;
    Events.ClientListen("ServerBuffEvent", function(p43, p44, p45, p46, p47, p48) -- Line: 388
        -- upvalues: u40 (copy), Buffs (ref), u41 (copy), u1 (ref), OsTime (ref)
        local v49 = u40;

        if p44 ~= nil then
            require(game.ReplicatedStorage.Buffs);
            local v50 = Buffs.Get(p44);

            if not v50 then
                print("Error: No buff named " .. tostring(p44));

                return;
            end;

            if v50.DisplayPermanent then
                v49 = u41;
            else
                v49 = u40;
            end;
        end;

        if p43 ~= "Apply" and p43 ~= "Continue" then
            if p43 == "ChangeCombo" then
                local v51 = v49.TilesByTag[p44];

                if not v51 then
                    return;
                end;

                v51:SetCombo(p47);

                if v51.TimerDur then
                    v51:SetBuffTimer(OsTime(), v51.TimerDur);
                end;

                v51:Pop();

                return;
            end;

            if p43 == "RemoveLostOnDeath" then
                local v52 = {};

                for _, v in ipairs(v49.TileList) do
                    if v.Buff and Buffs.Get(v.Buff).LostOnDeath then
                        table.insert(v52, v);
                    end;
                end;

                for _, v in ipairs(v52) do
                    v:Destroy();
                end;

                v49:PackDown();

                return;
            end;

            if p43 == "RemoveAll" then
                local v53 = {};

                for _, v in ipairs(v49.TileList) do
                    if v.Buff then
                        table.insert(v53, v);
                    end;
                end;

                for _, v in ipairs(v53) do
                    v:Destroy();
                end;

                v49:PackDown();

                return;
            end;

            if p43 == "Remove" then
                local v54 = v49.TilesByTag[p44];

                if v54 then
                    v54:Destroy();
                    v49:PackDown();
                end;

                return;
            end;

            if p43 ~= "ChangeStartTime" then
                return;
            end;

            local v55 = v49.TilesByTag[p44];

            if not v55 then
                return;
            end;

            if v55.TimerDur then
                v55:SetBuffTimer(p45, v55.TimerDur);
            end;

            return;
        end;

        local v56 = v49.TilesByTag[p44];

        if v56 then
            v56:Update(p44, p45, p46, p47, p48);

            if Buffs.Get(p44).FillDur then
                v56:Pop(UDim2.new(0.8, 0, 0.8, 0));

                return;
            end;

            v56:Pop();

            return;
        end;

        local v57 = Buffs.Get(p44);

        if v57 == nil then
            return;
        end;

        if v57.Hidden then
            return;
        end;

        local v58 = u1.New(p44, p45, p46, p47, p48);
        v49:AddTile(v58);

        if p46 then
            v58.TimerDur = p46;
        end;

        if v58.TimerDur then
            v58:SetBuffTimer(v58.TimerStart, v58.TimerDur);
        end;
    end);
    Events.ClientCall("ClientBuffsInit");
end;

function u1.GetBuffInfo(p59) -- Line: 599
    -- upvalues: u2 (ref), u3 (ref)
    if not u2 then
        return nil;
    end;

    local v60 = u2.TilesByTag[p59] or u3.TilesByTag[p59];

    if v60 then
        return v60.TimerStart, v60.Combo;
    end;

    return nil, nil;
end;

function u1.GetBuffTile(p61) -- Line: 624
    -- upvalues: u2 (ref), u3 (ref)
    if u2 then
        return u2.TilesByTag[p61] or u3.TilesByTag[p61];
    end;

    return nil;
end;

return u1;