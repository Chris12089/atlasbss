-- Decompiled with Potassium's decompiler.

local u1 = {};
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local HCCellTypes = require(game.ReplicatedStorage.HCCellTypes);
require(game.ReplicatedStorage.CellTools);
local Events = require(game.ReplicatedStorage.Events);
local EggTypes = require(game.ReplicatedStorage.EggTypes);
HCCellTypes:NameToID("Empty");
local _ = require(game.ReplicatedFirst.PlaceInfo).IsHiveHub;

function u1.GetUnlockedCellCount() -- Line: 24
    return 25;
end;

function u1.GetSizeX() -- Line: 28
    return 5;
end;

function u1.GetSizeY() -- Line: 29
    return 10;
end;

function u1.GetLocalPlayerHoneycomb() -- Line: 32
    local LocalPlayer = game:GetService("Players").LocalPlayer;

    if LocalPlayer == nil then
        return nil;
    end;

    local Honeycomb = LocalPlayer:FindFirstChild("Honeycomb");

    if Honeycomb == nil then
        return nil;
    end;

    return Honeycomb.Value;
end;

local function cellTag(p2, p3) -- Line: 46
    return "C" .. p2 .. "," .. p3 .. "";
end;

function u1.PartToCellModel(p4, p5) -- Line: 50
    -- upvalues: u1 (copy)
    local v6 = p5 or u1.GetLocalPlayerHoneycomb();

    if not v6 then
        return nil;
    end;

    local HiveView = game.ReplicatedStorage:FindFirstChild("HiveView");

    if HiveView and game.Players.LocalPlayer then
        local success, result = pcall(require, HiveView);

        if success and result.IsOpen() then
            p4 = result.SlotPartUnderMouse() or p4;
        end;
    end;

    if p4 == nil then
        return nil;
    end;

    local Parent = p4.Parent;

    if Parent == nil then
        return nil;
    end;

    local Parent2 = Parent.Parent;

    if Parent2 == nil then
        return nil;
    end;

    if Parent2 ~= v6.Cells then
        return nil;
    end;

    if Parent.CellLocked.Value then
        return nil;
    end;

    return Parent;
end;

function u1.GetLocalPlayerCell(p7, p8) -- Line: 97
    -- upvalues: u1 (copy), ClientStatCache (copy)
    local LocalPlayerHoneycomb = u1.GetLocalPlayerHoneycomb();

    if LocalPlayerHoneycomb == nil then
        return nil;
    end;

    local v9 = ClientStatCache:Get("Honeycomb");
    game.Workspace:WaitForChild("Bees");
    local v10 = LocalPlayerHoneycomb.Cells:FindFirstChild("C" .. p7 .. "," .. p8 .. "");

    if v10 == nil then
        return nil;
    end;

    local v11 = v9["x" .. p7];

    if v11 ~= nil then
        v11 = v11["y" .. p8];
    end;

    return {
        Body = v10,
        Type = not v11 and "Empty" or v11.Type .. "Bee",
        File = v11,
        X = p7,
        Y = p8,
        Locked = v10.CellLocked.Value
    };
end;

function u1.ForEachLocalCell(p12, p13) -- Line: 133
    -- upvalues: u1 (copy), ClientStatCache (copy)
    local LocalPlayerHoneycomb = u1.GetLocalPlayerHoneycomb();

    if LocalPlayerHoneycomb == nil then
        return;
    end;

    local v14 = ClientStatCache:Get("Honeycomb");

    if not v14 then
        return;
    end;

    for i = 1, 5 do
        local v15 = i;

        for i2 = 1, 10 do
            local v16 = LocalPlayerHoneycomb.Cells:FindFirstChild("C" .. v15 .. "," .. i2 .. "");

            if v16 == nil then
                return nil;
            end;

            local v17 = v14["x" .. v15];

            if v17 ~= nil then
                v17 = v17["y" .. i2];
            end;

            p12({
                Body = v16,
                Type = not v17 and "Empty" or v17.Type .. "Bee",
                File = v17,
                X = v15,
                Y = i2,
                Locked = v16.CellLocked.Value
            });

            if p13 and p13.Break then
                return;
            end;

            local _ = i2;
        end;
    end;
end;

function u1.RevertLocalHiveAppearance() -- Line: 173
    -- upvalues: u1 (copy), HCCellTypes (copy)
    u1.ForEachLocalCell(function(p18) -- Line: 176
        -- upvalues: HCCellTypes (ref)
        if not p18.Locked then
            local Value = p18.Body.CellType.Value;
            p18.Body.Backplate.Material = "Plastic";
            p18.Body.Backplate.Transparency = HCCellTypes:GetTransparency(Value);
            p18.Body.Backplate.Color = HCCellTypes:GetColor(Value);
        end;
    end);
end;

local function roughPercent(p19) -- Line: 198
    local math_floor_ret = math.floor(p19 * 100 + 0.5);

    return math_floor_ret < 1 and p19 > 0 and "under 1%" or (math_floor_ret > 99 and p19 < 1 and "over 99%" or "~" .. math_floor_ret .. "%");
end;

local function ratePercent(p20) -- Line: 213
    local v21 = p20 * 100;

    if v21 >= 10 then
        return math.floor(v21 + 0.5) .. "%";
    end;

    return string.format("%.2g", v21) .. "%";
end;

local function confirmUntilMutation(p22, p23, p24, p25, p26) -- Line: 227
    local QuestionBox = require(game.ReplicatedStorage.Gui.QuestionBox);
    local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

    if p25 then
        if p25 > 1 then
            p26 = p25;
        end;
    end;

    local v27 = p24.Rate * 100;
    local v28;

    if v27 >= 10 then
        v28 = math.floor(v27 + 0.5) .. "%";
    else
        v28 = string.format("%.2g", v27) .. "%";
    end;

    local v29 = 1 - math.pow(1 - p24.Rate, p26);

    if p24.Rate < 1 then
        v29 = math.min(v29, 0.999);
    end;

    local v30;

    if p24.Radioactive then
        local PluralDisplayName = p22.PluralDisplayName;
        local DisplayName = p22.DisplayName;
        local v31 = NumberCommas(p26);
        local math_floor_ret = math.floor(v29 * 100 + 0.5);
        v30 = "☢️ Feed " .. PluralDisplayName .. " to " .. p23 .. " Bee until mutation? About " .. v28 .. " chance per " .. DisplayName .. ". Warning: may use all " .. v31 .. " (" .. (math_floor_ret < 1 and v29 > 0 and "under 1%" or (math_floor_ret > 99 and v29 < 1 and "over 99%" or "~" .. math_floor_ret .. "%")) .. " chance to mutate). ☢️";
    else
        local DisplayName = p22.DisplayName;
        local v32 = NumberCommas(p26);
        local math_floor_ret = math.floor(v29 * 100 + 0.5);
        v30 = "⚠️ " .. p23 .. " Bee is NOT Radioactive: about " .. v28 .. " chance per " .. DisplayName .. ". Feeding until it mutates may use all " .. v32 .. " (" .. (math_floor_ret < 1 and v29 > 0 and "under 1%" or (math_floor_ret > 99 and v29 < 1 and "over 99%" or "~" .. math_floor_ret .. "%")) .. " chance to mutate). Continue? ⚠️";
    end;

    if not QuestionBox.Ask(v30, true) then
        return false;
    end;

    local v33 = nil;

    if p24.HasMutation and p24.HasBeequip then
        v33 = "⚠️ A new mutation will REPLACE " .. p23 .. " Bee\'s mutation and unequip its Beequip. Continue? ⚠️";
    elseif p24.HasMutation then
        v33 = "⚠️ This may REPLACE " .. p23 .. " Bee\'s current mutation. Continue? ⚠️";
    elseif p24.HasBeequip then
        v33 = "⚠️ A mutation will unequip " .. p23 .. " Bee\'s Beequip. Continue? ⚠️";
    end;

    return (not v33 or QuestionBox.Ask(v33, true)) and true or false;
end;

function u1.BuildEditor(p34, u35) -- Line: 278
    -- upvalues: u1 (copy), EggTypes (copy), ClientStatCache (copy), HCCellTypes (copy), Events (copy), confirmUntilMutation (copy)
    local LocalPlayerHoneycomb = u1.GetLocalPlayerHoneycomb();
    local u36 = EggTypes.Get(p34);
    local u37 = ClientStatCache:Get("Honeycomb");
    local Bees = game.Workspace:WaitForChild("Bees");

    local function getStats() -- Line: 294
        -- upvalues: ClientStatCache (ref)
        return ClientStatCache:Get();
    end;

    local function getCell(p38, p39) -- Line: 301
        -- upvalues: LocalPlayerHoneycomb (copy), u37 (copy)
        local v40 = LocalPlayerHoneycomb.Cells:FindFirstChild("C" .. p38 .. "," .. p39 .. "");

        if v40 == nil then
            return nil;
        end;

        local v41 = u37["x" .. p38];

        if v41 ~= nil then
            v41 = v41["y" .. p39];
        end;

        return {
            Body = v40,
            Type = not v41 and "Empty" or v41.Type .. "Bee",
            X = p38,
            Y = p39,
            Locked = v40.CellLocked.Value
        };
    end;

    local function getNeighbors(u42, u43) -- Line: 322
        -- upvalues: getCell (copy)
        local u44 = {};

        local function pushNeighbor(p45, p46) -- Line: 325
            -- upvalues: u42 (copy), u43 (copy), getCell (ref), u44 (copy)
            local v47 = getCell(u42 + p45, u43 + p46);

            if v47 ~= nil then
                table.insert(u44, v47);
            end;
        end;

        local v48 = getCell(u42 + 0, u43 + 1);

        if v48 ~= nil then
            table.insert(u44, v48);
        end;

        local v49 = getCell(u42 + 0, u43 + -1);

        if v49 ~= nil then
            table.insert(u44, v49);
        end;

        local v50 = getCell(u42 + -1, u43 + 0);

        if v50 ~= nil then
            table.insert(u44, v50);
        end;

        local v51 = getCell(u42 + 1, u43 + 0);

        if v51 ~= nil then
            table.insert(u44, v51);
        end;

        local v52 = (u42 - 1) % 2 == 1 and 1 or -1;
        local v53 = getCell(u42 + -1, u43 + v52);

        if v53 ~= nil then
            table.insert(u44, v53);
        end;

        local v54 = getCell(u42 + 1, u43 + v52);

        if v54 ~= nil then
            table.insert(u44, v54);
        end;

        return u44;
    end;

    local function cellIsRooted(p55, p56) -- Line: 348
        -- upvalues: getNeighbors (copy)
        if p56 == 1 then
            return true;
        end;

        local v57 = getNeighbors(p55, p56);

        for _, v in ipairs(v57) do
            if v.Type ~= "Empty" then
                return true;
            end;
        end;

        return false;
    end;

    local u58;

    if u36.Transform or u36.TreatValue then
        u58 = function(p59, p60, p61) -- Line: 361
            -- upvalues: u36 (copy)
            if not u36.ValidBees then
                return p59 ~= "Empty";
            end;

            for _, v in ipairs(u36.ValidBees) do
                if v .. "Bee" == p59 then
                    return true;
                end;
            end;

            return false;
        end;
    elseif u36.WaxEffect then
        local BeeStats = require(game.ReplicatedStorage.BeeStats);

        u58 = function(p62, p63, p64) -- Line: 384
            -- upvalues: u37 (copy), BeeStats (copy)
            if p62 == "Empty" then
                return false;
            end;

            local BeeFile = require(game.ReplicatedStorage.HoneycombFileTools).GetBeeFile(u37, p63, p64);

            return BeeStats.GetBeequip(BeeFile) ~= nil;
        end;
    else
        u58 = u36.SlotSwapper and function(p65, p66, p67) -- Line: 409
            -- upvalues: getNeighbors (copy)
            local v68;

            if p65 == "Empty" then
                if p67 == 1 then
                    return true;
                end;

                local v69 = getNeighbors(p66, p67);

                for _, v in ipairs(v69) do
                    if v.Type ~= "Empty" then
                        return true;
                    end;
                end;

                v68 = false;
            else
                v68 = true;
            end;

            return v68;
        end or (u36.TrueEgg and function(p70, p71, p72) -- Line: 415
            -- upvalues: getNeighbors (copy)
            local v73;

            if p70 == "Empty" then
                if p72 == 1 then
                    v73 = true;
                else
                    local v74 = getNeighbors(p71, p72);
                    v73 = false;

                    for _, v in ipairs(v74) do
                        if v.Type ~= "Empty" then
                            v73 = true;
                            break;
                        end;
                    end;
                end;

                if not v73 then
                    v73 = p70 ~= "Empty";
                end;
            else
                v73 = p70 ~= "Empty";
            end;

            return v73;
        end or function(p75, p76, p77) -- Line: 420
            -- upvalues: getNeighbors (copy)
            local v78;

            if p75 == "Empty" then
                if p77 == 1 then
                    return true;
                end;

                local v79 = getNeighbors(p76, p77);

                for _, v in ipairs(v79) do
                    if v.Type ~= "Empty" then
                        return true;
                    end;
                end;

                v78 = false;
            else
                v78 = false;
            end;

            return v78;
        end);
    end;

    if u36.RestrictedBeeTypes then
        u58 = function(p80, p81, p82) -- Line: 427
            -- upvalues: u58 (copy), u36 (copy), u37 (copy)
            if not u58(p80, p81, p82) then
                return false;
            end;

            for _, v in ipairs(u36.RestrictedBeeTypes) do
                if p80 == v .. "Bee" then
                    if not u36.RestrictOnlyIfGifted then
                        return false;
                    end;

                    local v83 = u37["x" .. p81]["y" .. p82];

                    if v83.Traits then
                        for _, v2 in ipairs(v83.Traits) do
                            if v2 == "Gifted" then
                                return false;
                            end;
                        end;
                    end;
                end;
            end;

            return true;
        end;
    end;

    local u84 = {
        DragStartTime = 0
    };
    local u85 = nil;
    local u86 = nil;
    local u87 = nil;
    local u88 = nil;
    local u89 = true;

    local function uncolorTargetCell() -- Line: 481
        -- upvalues: u85 (ref), u87 (ref), u88 (ref)
        if not u85 then
            return;
        end;

        u85.Body.Backplate.Transparency = u87;
        u85.Body.Backplate.Color = u88;
    end;

    function u84.EggDragStart(p90) -- Line: 491
        -- upvalues: u84 (copy), u36 (copy), LocalPlayerHoneycomb (copy), getCell (copy), u58 (ref)
        u84.DragStartTime = os.clock();

        if not u36.PlayerActive then
            if not u36.Unhatchable then
                if LocalPlayerHoneycomb == nil then
                    return;
                end;

                for i = 1, 5 do
                    local v91 = i;

                    for i2 = 1, 10 do
                        local v92 = getCell(v91, i2);
                        local v93;

                        if v92.Locked or not u58(v92.Type, v91, i2) then
                            v93 = i2;
                        else
                            v92.Body.Backplate.Transparency = 0;
                            v92.Body.Backplate.Material = "Neon";
                            v92.Body.Backplate.Color = BrickColor.Green().Color;
                            v93 = i2;
                        end;
                    end;
                end;
            end;

            return;
        end;

        local Active = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();

        if Active and not u36.QuickbarDisable then
            Active:Highlight();
        end;

        if u36.SlotSwapper and LocalPlayerHoneycomb ~= nil then
            for i = 1, 5 do
                local v94 = i;

                for i2 = 1, 10 do
                    local v95 = getCell(v94, i2);
                    local v96;

                    if v95 and (not v95.Locked and u58(v95.Type, v94, i2)) then
                        v95.Body.Backplate.Transparency = 0;
                        v95.Body.Backplate.Material = "Neon";
                        v95.Body.Backplate.Color = BrickColor.Green().Color;
                        v96 = i2;
                    else
                        v96 = i2;
                    end;
                end;
            end;
        end;
    end;

    local PAGuiGrid = require(game.ReplicatedStorage.Gui.PlayerActivesGui.PAGuiGrid);

    function u84.EggDragUpdate() -- Line: 577
        -- upvalues: u35 (copy), u89 (ref), PAGuiGrid (copy), u36 (copy), u86 (ref), u85 (ref), u87 (ref), u88 (ref), LocalPlayerHoneycomb (copy), Bees (copy), u1 (ref), u58 (ref)
        local Mouse = game:GetService("Players").LocalPlayer:GetMouse();

        if Mouse == nil then
            return;
        end;

        local X = Mouse.X;
        local Y = Mouse.Y;
        local AbsolutePosition = u35.AbsolutePosition;
        local v97 = AbsolutePosition + u35.AbsoluteSize;
        local v98;

        if AbsolutePosition.X < X and (X < v97.X and AbsolutePosition.Y < Y) then
            v98 = Y < v97.Y;
        else
            v98 = false;
        end;

        u89 = v98;
        local Active = PAGuiGrid.GetActive();

        if Active then
            local v99 = Active:CheckDepositSlot(u36.PlayerActive, Mouse.X, Mouse.Y);
            local _, _, _, _ = Active:GetBoundingBox();

            if v99 then
                u86 = v99;

                if u85 then
                    u85.Body.Backplate.Transparency = u87;
                    u85.Body.Backplate.Color = u88;
                end;

                u85 = nil;

                return;
            end;
        end;

        u86 = nil;

        if LocalPlayerHoneycomb == nil then
            return;
        end;

        Mouse.TargetFilter = Bees;
        local v100 = u1.PartToCellModel(Mouse.Target, LocalPlayerHoneycomb);

        if u85 ~= nil and (v100 ~= u85.Body and u85) then
            u85.Body.Backplate.Transparency = u87;
            u85.Body.Backplate.Color = u88;
        end;

        if v100 == nil then
            u85 = nil;
        elseif u85 == nil or u85.Body ~= v100 then
            u87 = v100.Backplate.Transparency;
            u88 = v100.Backplate.Color;
            local Value = v100.CellX.Value;
            local Value2 = v100.CellY.Value;
            local Value3 = v100.CellType.Value;
            local v101 = false;

            if u58(Value3, Value, Value2) then
                v100.Backplate.Color = BrickColor.White().Color;
                v101 = true;
            else
                v100.Backplate.Color = BrickColor.Red().Color;
            end;

            v100.Backplate.Transparency = 0;
            u85 = {
                Body = v100,
                Type = Value3,
                X = Value,
                Y = Value2,
                Eligable = v101
            };
        end;
    end;

    function u84.CanUseOn(p102, p103, p104) -- Line: 682
        -- upvalues: u58 (ref)
        return u58(p102, p103, p104) == true;
    end;

    function u84.ConstructCell(p105, u106, u107, p108) -- Line: 687
        -- upvalues: EggTypes (ref), ClientStatCache (ref), HCCellTypes (ref), Events (ref), u37 (copy), confirmUntilMutation (ref), u1 (ref)
        local v109 = EggTypes.Get(p105);

        if not v109 then
            return nil;
        end;

        local v110 = ClientStatCache:Get();
        local v111 = v110.Eggs[p105] or 0;

        if not require(game.ReplicatedStorage.HiveReach).ClientCheck("use " .. (v109.DisplayName or p105)) then
            return v111, false;
        end;

        local v112 = false;
        local v113 = false;
        local v114;

        if v109.TreatValue then
            local BeeType = HCCellTypes:GetBeeType(p108.Type);

            if v109.AlwaysUse1 or v111 == 1 then
                local v115 = "Give " .. v109.DisplayName .. " to " .. BeeType .. " Bee?";

                if require(game.ReplicatedStorage.Gui.QuestionBox).Ask(v115) then
                    v114 = 1;
                else
                    v114 = 0;
                end;
            else
                local v116 = "How many " .. v109.PluralDisplayName .. " will you feed to " .. BeeType .. " Bee?";
                local v117 = nil;
                local v118 = nil;
                local v119, v120, v121 = Events.ClientCall("GetBondToLevel", u106, u107, p105);
                local v122 = not v119 or v119 <= 0;
                local v123 = false;
                local _ = v109.TreatValue;
                local v124 = require(game.ReplicatedStorage.BeeTypes):Get(BeeType);

                if v124 and (v124.Tastes and (v124.Tastes.Treats and v124.Tastes.Treats.Likes)) then
                    for _, v in ipairs(v124.Tastes.Treats.Likes) do
                        if v == p105 then
                            v123 = true;
                            break;
                        end;
                    end;
                end;

                local v125 = not v123 and (v109.TraitRates and (v109.TraitRates.Gifted and v109.TraitRates.Gifted < 1)) and true or v123;

                if v125 then
                    local BeeFile = require(game.ReplicatedStorage.HoneycombFileTools).GetBeeFile(u37, u106, u107);

                    if require(game.ReplicatedStorage.BeeStats).HasTrait(BeeFile, "Gifted") then
                        v125 = false;
                    end;
                end;

                if not v122 then
                    local TreatValue = v109.TreatValue;

                    if v123 then
                        TreatValue = TreatValue * 2;
                    end;

                    v117 = math.ceil(v119 / (TreatValue * v120));

                    if v111 < v117 then
                        v122 = true;
                    else
                        v118 = "  Lvl Up (" .. v117 .. ")  ";
                    end;
                end;

                if v122 then
                    v118 = "  All (" .. v111 .. ")  ";
                    v117 = v111;
                end;

                local v126;

                if v121 == nil then
                    v126 = false;
                else
                    v126 = not v125;
                end;

                local v127;

                if v126 and (v121.RadioactiveOnly and not v121.Radioactive) then
                    v127 = "The bee must be Radioactive to use this feature.";
                else
                    v127 = nil;
                end;

                while true do
                    v114, v112, v113 = require(game.ReplicatedStorage.Gui.QuantityBox).Ask(v116, v117, v118, v125, v111, v126, v127);
                    local v128;

                    if v112 then
                        local v129 = v114 == 1 and "⚠️ Feeding until gifted is not guaranteed to work and may use ALL your treats. Continue? ⚠️" or "⚠️ Feeding until gifted is not guaranteed to work and may use all " .. require(game.ReplicatedStorage.NumberCommas)(v114) .. " treats. Continue? ⚠️";
                        v128 = require(game.ReplicatedStorage.Gui.QuestionBox).Ask(v129, true);
                    else
                        if not v113 then
                            break;
                        end;

                        v128 = confirmUntilMutation(v109, BeeType, v121, v114, v111);
                    end;

                    if v128 then
                        break;
                    end;
                end;

                if not v114 then
                    v114 = 0;
                end;
            end;

            if v114 <= 0 then
                return v111, false;
            end;
        else
            v114 = 1;
        end;

        if v109.WaxEffect then
            v114 = 0;
            local LocalPlayerCell = u1.GetLocalPlayerCell(u106, u107);

            if LocalPlayerCell and LocalPlayerCell.File then
                local Beequip = require(game.ReplicatedStorage.BeeStats).GetBeequip(LocalPlayerCell.File);

                if Beequip then
                    local BeequipFile = require(game.ReplicatedStorage.Beequips.BeequipFile);
                    setmetatable(Beequip, BeequipFile);
                    local TypeDef = Beequip:GetTypeDef();

                    if TypeDef then
                        local v130 = "Use the " .. v109.DisplayName .. " on " .. tostring(LocalPlayerCell.File.Type) .. " Bee\'s " .. tostring(TypeDef.DisplayName) .. "?";
                        v114 = require(game.ReplicatedStorage.Gui.QuestionBox).Ask(v130) and 1 or 0;
                    end;
                end;
            end;
        end;

        local v131 = nil;

        if v109.TrueEgg or v109.Transform then
            local StatTools = require(game.ReplicatedStorage.StatTools);
            local v132 = "Hatch " .. v109.DisplayName .. "?";

            if p108.Type then
                local BeeType = HCCellTypes:GetBeeType(p108.Type);

                if BeeType then
                    v132 = (v109.CellType == "Empty" and "Remove " or "Transform ") .. BeeType .. " Bee?";
                end;
            end;

            local v133 = false;
            local AutoJellyTools = require(game.ReplicatedStorage.AutoJellyTools);
            local Settings = AutoJellyTools.GetSettings(v110);
            local v134 = v109.AutoJelly and Settings.BeeType;
            local u135 = v109.AutoJelly and (StatTools.GetSetting(v110, "RollToLegendary") or StatTools.GetSetting(v110, "RollToGifted") or (StatTools.GetSetting(v110, "RollToMythic") or StatTools.GetSetting(v110, "RollToMutation") or (v134 or AutoJellyTools.IsOn(Settings))));
            local v136 = nil;
            local u137;

            if AutoJellyTools.REMINDERS_ENABLED and v109.AutoJelly then
                local v138;

                if Settings.Mutation then
                    local success, result = pcall(Events.ClientCall, "GetAutoJellyBeeInfo", u106, u107);

                    if success and type(result) == "table" then
                        v138 = result.Radioactive == true;
                    else
                        local BeeFile = require(game.ReplicatedStorage.HoneycombFileTools).GetBeeFile(u37, u106, u107);

                        if BeeFile == nil then
                            v138 = false;
                        else
                            v138 = (BeeFile.Radiation or 0) > 0;
                        end;
                    end;
                else
                    v138 = false;
                end;

                local v139;
                v139, u137 = pcall(AutoJellyTools.GetReminders, v109, Settings, v109.MutationRate, v111, v138);

                if v139 then
                    u135 = u137.IsOn;
                else
                    warn("Auto-Jelly reminders: " .. tostring(u137));
                    u137 = v136;
                end;
            else
                u137 = v136;
            end;

            if u135 then
                if u137 then
                    if u137.Short then
                        v132 = v132 .. " (Auto-Jelly is ON: " .. u137.Short .. ")";
                    else
                        v132 = v132 .. " (Auto-Jelly is ON)";
                    end;
                elseif v134 then
                    v132 = v132 .. " (Auto-Jelly is ON: until " .. AutoJellyTools.DescribeTarget(Settings) .. ")";
                else
                    v133 = StatTools.GetSetting(v110, "RollToMythic") and (StatTools.GetSetting(v110, "RollToGifted") or StatTools.GetSetting(v110, "RollToMutation")) and true or v133;
                    v132 = v132 .. " (Auto-Jelly is ON)";
                end;
            end;

            local function askAboutJelly(p140, p141) -- Line: 1018
                -- upvalues: u135 (ref), u137 (ref)
                local v142 = u135 and u137 and u137.StopsBox;

                if v142 then
                    local success, result = pcall(require, game.ReplicatedStorage.Gui.AutoJellyStopsBox);

                    if success then
                        return result.Ask(p140, p141, v142);
                    end;

                    warn("Auto-Jelly stops box: " .. tostring(result));
                end;

                return require(game.ReplicatedStorage.Gui.QuestionBox).Ask(p140, p141);
            end;

            if not askAboutJelly(v132) then
                return v111, false;
            end;

            if StatTools.CheckIfRoboBearChallengeIsActive(v110) and not require(game.ReplicatedStorage.Gui.QuestionBox).Ask("⚠️ Hatching or transforming a bee will end your Robo Bear Challenge. Continue?⚠️", true) then
                return v111, false;
            end;

            local success, result = pcall(function() -- Line: 1051
                -- upvalues: u106 (copy), u107 (copy)
                return require(game.ReplicatedStorage.Gui.HiveComboWarning).Confirm(u106, u107);
            end);

            if success and not result then
                return v111, false;
            end;

            if u135 and (v109.Name == "StarJelly" and not askAboutJelly("⚠️You are about to Auto-Jelly using Star Jellies. Continue?⚠️", true)) then
                return v111, false;
            end;

            if u137 then
                for _, v in ipairs(u137.Boxes) do
                    if not askAboutJelly(v, true) then
                        return v111, false;
                    end;
                end;
            end;

            if v133 and not (u137 or require(game.ReplicatedStorage.Gui.QuestionBox).Ask("⚠️The Auto-Jelly settings you have selected are extremely rare. Continue?⚠️", true)) then
                return v111, false;
            end;

            if u135 and (v134 and not u137) then
                for _, v in ipairs(AutoJellyTools.GetBeeTypeWarnings(v109, Settings, v109.MutationRate)) do
                    if not require(game.ReplicatedStorage.Gui.QuestionBox).Ask(v, true) then
                        return v111, false;
                    end;
                end;
            end;

            if v109.RarityChoice and v109.RarityChoice == "Mythic" then
                v131 = require(game.ReplicatedStorage.Gui.ChooseAMythicGui).Open();
            end;
        end;

        local v143, v144, v145, v146, v147 = Events.ClientCall("ConstructHiveCellFromEgg", u106, u107, p105, v114, v113 and "Mutation" or v112, v131);

        if v144 then
            ClientStatCache:Set({ "Eggs", p105 }, v143);
            ClientStatCache:Set("DiscoveredBees", v146);
            ClientStatCache:Set("Honeycomb", v145);
            ClientStatCache:Set({ "Totals", "EggUses" }, v147);
            require(game.ReplicatedStorage.GateManager).UpdateGateColors();
        end;

        return v143, v144;
    end;

    function u84.EggDragEnd(p148) -- Line: 1151
        -- upvalues: u84 (copy), EggTypes (ref), LocalPlayerHoneycomb (copy), u1 (ref), PAGuiGrid (copy), u86 (ref), u85 (ref), u89 (ref), getCell (copy), HCCellTypes (ref)
        u84.EggDragUpdate();
        local v149 = EggTypes.Get(p148);

        if not v149 then
            return;
        end;

        if v149.SlotSwapper and LocalPlayerHoneycomb ~= nil then
            u1.RevertLocalHiveAppearance();
        end;

        local Active = PAGuiGrid.GetActive();
        Active:Unhighlight();

        if not u86 then
            if v149.SlotSwapper then
                local u150, u151;

                if u85 and (u85.Eligable and not u89) then
                    u150 = u85.X;
                    u151 = u85.Y;
                else
                    u150 = nil;
                    u151 = nil;
                end;

                if not u89 or os.clock() - u84.DragStartTime < 0.2 then
                    local success, result = pcall(function() -- Line: 1204
                        -- upvalues: u150 (ref), u151 (ref)
                        require(game.ReplicatedStorage.Gui.SlotSwapperGui).Begin(u150, u151);
                    end);

                    if not success then
                        warn("Slot-Swapper: " .. tostring(result));
                    end;
                end;

                return nil, false;
            end;

            if v149.Usable then
                local v152 = false;
                local v153 = false;

                if u89 then
                    if os.clock() - u84.DragStartTime < 0.2 then
                        v152 = true;
                        v153 = true;
                    end;
                else
                    v153 = v149.CarefulUsage;
                    v152 = true;
                end;

                if v149.BannedPlaceTypes then
                    local PlaceType = require(game.ReplicatedFirst.PlaceInfo).PlaceType;

                    if v149.BannedPlaceTypes[PlaceType] then
                        v152 = false;
                        local v154 = "Cannot use " .. v149.DisplayName .. " in ";
                        local v155;

                        if PlaceType == "HiveHub" then
                            v155 = v154 .. "the Hive Hub";
                        else
                            v155 = v154 .. "this challenge";
                        end;

                        require(game.ReplicatedStorage.AlertBoxes):Push(v155, nil, "Red");
                    end;
                end;

                if v152 then
                    if v153 and not v149.AsksOwnQuestion then
                        local QuestionBox = require(game.ReplicatedStorage.Gui.QuestionBox);
                        local v156 = v149.UseAction or "Use";

                        if type(v156) == "function" then
                            local v157 = v156();
                            v152 = QuestionBox.Ask(v157);
                        else
                            v152 = QuestionBox.Ask(v156 .. " " .. v149.DisplayName .. "?");
                        end;
                    end;

                    if v152 then
                        v149.PlayerActive:ClientActivate();
                    end;
                end;
            end;

            if LocalPlayerHoneycomb == nil then
                return nil, false;
            end;

            for i = 1, 5 do
                local v158 = i;

                for i2 = 1, 10 do
                    local v159 = getCell(v158, i2);
                    local v160;

                    if v159.Locked then
                        v160 = i2;
                    else
                        local Value = v159.Body.CellType.Value;
                        v159.Body.Backplate.Material = "Plastic";
                        v159.Body.Backplate.Transparency = HCCellTypes:GetTransparency(Value);
                        v159.Body.Backplate.Color = HCCellTypes:GetColor(Value);
                        v160 = i2;
                    end;
                end;
            end;

            local v161 = false;

            if u85 == nil or not u85.Eligable then
                return nil, v161;
            end;

            local v162, v163 = u84.ConstructCell(p148, u85.X, u85.Y, u85);

            return v162, v163;
        end;

        if v149.PlayerActive and not v149.QuickbarDisable then
            if not Active then
                return;
            end;

            Active:AddPlayerActive(v149.PlayerActive, u86);
            Active:ClientSave();
        end;

        u86 = nil;
    end;

    return u84;
end;

function u1.BuildBeequipEquipEditor(u164) -- Line: 1398
    -- upvalues: u1 (copy), Events (copy)
    local TypeDef = u164:GetTypeDef();
    local LocalPlayerHoneycomb = u1.GetLocalPlayerHoneycomb();

    if not LocalPlayerHoneycomb then
        return nil;
    end;

    local Bees = game.Workspace:WaitForChild("Bees");
    local u165 = {
        Active = true,
        DragStartTime = 0
    };
    local u166 = nil;
    local u167 = nil;
    local u168 = nil;

    local function _() -- Line: 1422
        -- upvalues: u166 (ref), u167 (ref), u168 (ref)
        if not u166 then
            return;
        end;

        u166.Body.Backplate.Transparency = u167;
        u166.Body.Backplate.Color = u168;
    end;

    function u165.DragStart(p169) -- Line: 1430
        -- upvalues: u165 (copy), u1 (ref), TypeDef (copy)
        if not u165.Active then
            return;
        end;

        u165.DragStartTime = os.clock();
        u1.ForEachLocalCell(function(p170) -- Line: 1437
            -- upvalues: TypeDef (ref)
            if not TypeDef:CheckReqs(p170.File) then
                if p170.File then
                    p170.Body.Backplate.Transparency = 0;
                    p170.Body.Backplate.Material = "Neon";
                    p170.Body.Backplate.Color = Color3.fromRGB(161, 18, 20);
                end;

                return;
            end;

            p170.Body.Backplate.Transparency = 0;
            p170.Body.Backplate.Material = "Neon";
            p170.Body.Backplate.Color = BrickColor.Green().Color;
        end);
    end;

    function u165.DragUpdate() -- Line: 1456
        -- upvalues: u165 (copy), Bees (copy), u1 (ref), LocalPlayerHoneycomb (copy), u166 (ref), u167 (ref), u168 (ref), TypeDef (copy)
        if not u165.Active then
            return;
        end;

        local Mouse = game:GetService("Players").LocalPlayer:GetMouse();

        if Mouse == nil then
            return;
        end;

        Mouse.TargetFilter = Bees;
        local v171 = u1.PartToCellModel(Mouse.Target, LocalPlayerHoneycomb);

        if u166 ~= nil and (v171 ~= u166.Body and u166) then
            u166.Body.Backplate.Transparency = u167;
            u166.Body.Backplate.Color = u168;
        end;

        if v171 == nil then
            u166 = nil;
        elseif u166 == nil or u166.Body ~= v171 then
            u167 = v171.Backplate.Transparency;
            u168 = v171.Backplate.Color;
            local LocalPlayerCell = u1.GetLocalPlayerCell(v171.CellX.Value, v171.CellY.Value);

            if TypeDef:CheckReqs(LocalPlayerCell.File) then
                v171.Backplate.Color = BrickColor.White().Color;
                LocalPlayerCell.Eligable = true;
            else
                v171.Backplate.Color = BrickColor.Red().Color;
                LocalPlayerCell.Eligable = false;
            end;

            v171.Backplate.Transparency = 0;
            u166 = LocalPlayerCell;
        end;
    end;

    function u165.DragEnd() -- Line: 1527
        -- upvalues: u165 (copy), u1 (ref), u166 (ref), Events (ref), u164 (copy)
        if u165.Active then
            u165.DragUpdate();
            u165.Active = false;
            u1.RevertLocalHiveAppearance();

            if not (u166 and u166.Eligable) then
                return false;
            end;

            require(game.ReplicatedStorage.Beequips);

            if not require(game.ReplicatedStorage.HiveReach).ClientCheck("equip Beequips") then
                return false;
            end;

            local v172, v173 = Events.ClientCall("BeequipEvent", "Equip", {
                BeequipIDs = u164.IDs,
                X = u166.X,
                Y = u166.Y
            });

            return v172, v173;
        end;
    end;

    return u165;
end;

return u1;