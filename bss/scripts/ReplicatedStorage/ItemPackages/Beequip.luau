-- Decompiled with Potassium's decompiler.

local u1 = {};
local BeequipTypes = require(game.ReplicatedStorage.Beequips.BeequipTypes);
local Events = require(game.ReplicatedStorage.Events);

local function _updateGui() -- Line: 27
    local BeequipMenuManager = require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager);

    for _, v in ipairs({ "Case", "Storage" }) do
        local ByName = BeequipMenuManager.GetByName("Beequip " .. v);

        if ByName then
            ByName:Update();
        end;
    end;

    require(game.ReplicatedStorage.Gui.TradeGui).UpdateTradableInventory("Beequip");
end;

function u1.ResolveFileFromPack(p2, p3, p4) -- Line: 49
    local BeequipFile = require(game.ReplicatedStorage.Beequips.BeequipFile);

    if p2.File then
        return BeequipFile.FromData(p2.File);
    end;

    if not p4 then
        return nil;
    end;

    local Type = p2.Type;

    if Type then
        return BeequipFile.new(Type, p2.Quality, p4);
    end;

    warn("Beequip itempackage does not define beequip type");

    return nil;
end;

function u1.ResolveTypeFromPack(p5) -- Line: 77
    local v6;

    if p5.File then
        v6 = p5.File.T;
    else
        v6 = p5.Type;
    end;

    if v6 then
        return require(game.ReplicatedStorage.Beequips.BeequipTypes).Get(v6);
    end;

    return nil;
end;

function u1.Exists(p7) -- Line: 105
    -- upvalues: BeequipTypes (copy)
    return p7.File and true or BeequipTypes.Exists(p7.Type);
end;

function u1.PlayerHas(p8, p9) -- Line: 117
    local Beequips = require(game.ReplicatedStorage.Beequips);

    if not p8.File then
        if p8.Type then
            return Beequips.PlayerHasBeequipOfType(p9, p8.Type);
        end;

        return false;
    end;

    local v10 = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(p8.File);
    local v11, v12, v13 = Beequips.SearchPlayerStatsForFile(p9, v10);

    return v11, v12, v13;
end;

function u1.Title(p14) -- Line: 143
    -- upvalues: u1 (copy)
    local v15 = u1.ResolveTypeFromPack(p14);

    if v15 then
        return v15.Name;
    end;

    return nil;
end;

function u1.Description(p16, p17) -- Line: 154
    -- upvalues: u1 (copy)
    local v18 = u1.ResolveTypeFromPack(p16);

    return v18 and (v18.Description or "Error") or nil;
end;

function u1.GetCost(p19, p20) -- Line: 168
    return nil;
end;

function u1.CanGive(p21, p22) -- Line: 173
    -- upvalues: u1 (copy)
    if not u1.Exists(p21, p22) then
        return false;
    end;

    if p21.TreasureID ~= nil then
        local Treasures = p22.Treasures;

        if not Treasures then
            Treasures = {};
            p22.Treasures = Treasures;
        end;

        for _, v in ipairs(Treasures) do
            if v == p21.TreasureID then
                return false;
            end;
        end;
    end;

    if p21.File then
        local Beequips = require(game.ReplicatedStorage.Beequips);
        local v23 = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(p21.File);
        local v24, _, _ = Beequips.SearchPlayerStatsForFile(p22, v23);

        if v24 then
            return false;
        end;
    end;

    local v25 = u1.ResolveTypeFromPack(p21);

    if v25 then
        return not (v25.Unique and require(game.ReplicatedStorage.Beequips).PlayerHasBeequipOfType(p22, v25.Name));
    end;

    return false;
end;

function u1.CanPurchase(p26, p27) -- Line: 232
    return false;
end;

function u1.Give(p28, p29, p30) -- Line: 236
    -- upvalues: u1 (copy), Events (copy), _updateGui (copy)
    if not u1.CanGive(p28, p29, p30) then
        return false;
    end;

    if p28.TreasureID then
        local Treasures = p29.Treasures;
        local v31 = false;

        for _, v in ipairs(Treasures) do
            if v == p28.TreasureID then
                v31 = true;
                break;
            end;
        end;

        if not v31 then
            table.insert(Treasures, p28.TreasureID);
        end;
    end;

    local v32 = p28.File == nil;
    local v33 = u1.ResolveFileFromPack(p28, p29, p30);
    require(game.ReplicatedStorage.Beequips.BeequipFile);

    if p30 then
        if not v33 then
            return false;
        end;
    elseif not v33 then
        return false;
    end;

    local v34, v35 = require(game.ReplicatedStorage.Beequips).GiveBeequipToPlayerStats(p29, v33);

    if p28.Source == "DapperShop" then
        require(game.ReplicatedStorage.StatTools).IncrementTotal(p29, "DBPurchases", 1);
    end;

    if not v34 then
        return false;
    end;

    if p30 then
        require(game.ServerStorage.TradeDupeDetector).AddItemPack(p30, {
            Category = "Beequip",
            Type = p28.Type,
            File = v33
        }, v32);

        if not p28.Mute then
            local v36 = {
                File = v33
            };

            for i, v in pairs(p28) do
                v36[i] = v;
            end;

            Events.ServerCall("ServerItemPackEvent", p30, "Give", v36);
        end;
    else
        local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
        local v37 = p28.Logged == nil and true or p28.Logged == true;
        local v38 = "+1 " .. v33:GetDisplayName();

        if not p28.HideSource then
            local v39 = p28.VisibleSource or p28.Source;

            if v39 and type(v39) == "string" then
                v38 = v38 .. " (from " .. v39 .. ")";
            end;
        end;

        local v40 = nil;

        if v35 == "Storage" then
            v38 = v38 .. " (Sent To Beequip Storage)";

            if p28.OpenMenu then
                v40 = "Beequip Storage";
            end;
        elseif v35 == "Inbox" then
            v38 = v38 .. " (Sent To Beequip Inbox)";

            if p28.OpenMenu then
                v40 = "Beequip Inbox";
            end;
        elseif v35 == "Permanents" then
            v38 = v38 .. " (Sent to Permanent Storage)";
            v40 = "Permanent Beequips";
        elseif v35 == "Case" then
            local TypeDef = v33:GetTypeDef();

            if p28.OpenMenu or TypeDef.Permanent then
                v40 = "Beequip Case";
            end;
        end;

        AlertBoxes:Push(v38, nil, nil, not v37, false);
        _updateGui();

        if v40 then
            local ByName = require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager).GetByName(v40);

            if ByName then
                local Menu = ByName.Menu;

                if Menu then
                    Menu.OpenWithParent();
                end;

                local BeequipInspector = ByName.BeequipInspector;
                BeequipInspector:Close();
                BeequipInspector:SetBeequipFile(v33);
                BeequipInspector:Open();
            end;
        end;
    end;

    return true, v33;
end;

function u1.Take(p41, p42, p43) -- Line: 436
    -- upvalues: u1 (copy), Events (copy), _updateGui (copy)
    if not u1.Exists(p41) then
        return false;
    end;

    local Location = p41.Location;
    local File = p41.File;
    local BeequipFile = require(game.ReplicatedStorage.Beequips.BeequipFile);
    local v44 = BeequipFile.FromData(File);
    local Beequips = require(game.ReplicatedStorage.Beequips);
    local v45, v46, v47 = Beequips.SearchPlayerStatsForFile(p42, v44, Location == "Case");

    if not v45 then
        return false, "Could not find the beequip";
    end;

    if v46 == "Permanents" then
        return false, "Cannot discard permanent Beequips";
    end;

    local v48;

    if v46 == "Case" then
        local v49 = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry).FromData(p42.Beequips.Case[v47]);
        v48 = v49:FetchBeequip(p42);
        v49:Discard(p42);
    else
        v48 = BeequipFile.FromData(p42.Beequips[v46][v47]);
        table.remove(p42.Beequips[v46], v47);

        if v48:GetTypeDef().Permanent then
            Beequips.AddBeequipToPlayerStorage(p42, v48);
        end;
    end;

    if p43 then
        require(game.ServerStorage.TradeDupeDetector).RemoveItemPack({
            Category = "Beequip",
            File = v48
        });

        if not p41.Mute then
            Events.ServerCall("ServerItemPackEvent", p43, "Take", p41);
        end;

        require(game.ServerStorage.TradeManager).ResolveTradableItemTakenFromPlayer(p43);
    else
        _updateGui();

        if v48 and not p41.Mute then
            local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);

            if p41.Logged ~= nil then
                local _ = p41.Logged == true;
            end;

            if not p41.Expired then
                local v50;

                if v48:GetTypeDef().Permanent then
                    v50 = "Sent " .. v48:GetDisplayName() .. " to Permanent Storage";
                else
                    v50 = "-1 " .. v48:GetDisplayName();
                end;

                AlertBoxes:Push(v50, nil, nil, true, false);
            end;
        end;
    end;

    return true;
end;

function u1.Equippable(p51, p52, p53) -- Line: 557
    return false;
end;

function u1.PlayerHasEquipped(p54, p55) -- Line: 566
end;

function u1.PurchaseEffect(p56, p57, p58) -- Line: 574
end;

function u1.Unequip(p59, p60, p61) -- Line: 581
    -- upvalues: u1 (copy), Events (copy), _updateGui (copy)
    if not u1.Exists(p59, p60, p61) then
        return false;
    end;

    local File = p59.File;

    if not File then
        return false;
    end;

    local v62 = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(File);
    local v63 = require(game.ReplicatedStorage.Beequips).SearchForCaseEntry(p60, v62);

    if not v63 then
        return false;
    end;

    local v64 = v63:FetchBeequip(p60);
    local v65, v66 = v63:Unequip(p60);

    if not v65 then
        return;
    end;

    if p61 then
        if not p59.Mute then
            Events.ServerCall("ServerItemPackEvent", p61, "Unequip", p59);
        end;
    else
        _updateGui();

        if v66 and not p59.Mute then
            local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
            local v67 = p59.Logged == nil and true or p59.Logged == true;
            local v68 = v64:GetDisplayName() .. "\" from " .. v66.Type .. " Bee";
            AlertBoxes:Push("Removed \"" .. tostring(v68), nil, nil, not v67, false);
        end;

        require(game.ReplicatedStorage.Gui.QuestMenu).Update();
    end;
end;

function u1.Equip(p69, p70, p71) -- Line: 645
    -- upvalues: u1 (copy), Events (copy), _updateGui (copy)
    if not u1.Exists(p69, p70, p71) then
        return false;
    end;

    local File = p69.File;

    if not File then
        return false;
    end;

    local v72 = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(File);
    local v73 = p69.Location or "Case";
    local v74 = nil;

    if v73 == "Bee" then
        local BX = p69.BX;
        local BY = p69.BY;

        if not (BX and BY) then
            return false;
        end;

        local v75 = require(game.ReplicatedStorage.Beequips).SearchForCaseEntry(p70, v72);

        if not v75 then
            return false;
        end;

        local v76, v77;
        v76, v77, v74 = v75:Equip(p70, BX, BY);

        if not v76 then
            if v77 == "The bee already has a Beequip" then
                if v72:Equals((require(game.ReplicatedStorage.BeeStats).GetBeequip(v74))) then
                    u1.Unequip(p69, p70, p71);

                    return false;
                end;

                require(game.ReplicatedStorage.Beequips).UnequipBee(p70, v74);
                v76, v77, v74 = v75:Equip(p70, BX, BY);
            else
                local _ = v77 == "This Beequip is already equipped";
            end;
        end;

        v72 = v75:FetchBeequip(p70);

        if not v76 then
            if p71 then
                require(game.ServerStorage.PlayerTools).Alert(p71, v77, "Red");
            end;

            return false, v77;
        end;
    else
        local _ = v73 == "Case";
    end;

    if p71 then
        if not p69.Mute then
            local v78 = {
                File = v72
            };

            for i, v in pairs(p69) do
                v78[i] = v;
            end;

            Events.ServerCall("ServerItemPackEvent", p71, "Equip", v78);
        end;
    else
        _updateGui();

        if v73 == "Bee" and (v74 and not p69.Mute) then
            local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
            local v79 = p69.Logged == nil and true or p69.Logged == true;
            local v80 = v72:GetDisplayName() .. " to " .. v74.Type .. " Bee";
            AlertBoxes:Push("Equipped " .. tostring(v80), nil, nil, not v79, false);
        end;

        require(game.ReplicatedStorage.Gui.QuestMenu).Update();
    end;

    return true;
end;

function u1.Icon(p81) -- Line: 855
    -- upvalues: u1 (copy)
    if u1.Exists(p81) then
        return require(game.ReplicatedStorage.Beequips.BeequipTypes).Get(p81.Type).Icon;
    end;

    return nil;
end;

return u1;