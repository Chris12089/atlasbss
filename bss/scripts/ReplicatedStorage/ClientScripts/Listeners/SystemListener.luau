-- Decompiled with Potassium's decompiler.

local Events = require(game.ReplicatedStorage.Events);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
require(game.ReplicatedStorage.AlertBoxes);
local ClientStatCache2 = require(game.ReplicatedStorage.ClientStatCache);
require(game.ReplicatedStorage.ClientScripts.MonsterTimers);

local function reinitBeequips(p1) -- Line: 13
    -- upvalues: ClientStatCache2 (copy)
    local Beequips = require(game.ReplicatedStorage.Beequips);
    local v2 = ClientStatCache2:Get();

    if not v2 then
        return;
    end;

    Beequips.InitializePlayerStatClasses(v2);

    if p1.UpdateBeequipHiveView then
        require(game.ReplicatedStorage.Beequips.BeequipHiveView).Update(true, false);
        require(game.ReplicatedStorage.Gui.BeeInspector).UpdateStatBoxToActiveSlot();
    end;
end;

local function reinitStickers(p3) -- Line: 34
    -- upvalues: ClientStatCache2 (copy)
    local Stickers = require(game.ReplicatedStorage.Stickers);
    local v4 = ClientStatCache2:Get();
    Stickers.InitializePlayerStatClasses(v4);
end;

Events.ClientListen("ClientPrint", function(p5) -- Line: 40
    print(p5);
end);
local u6 = require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame";
Events.ClientListen("ServerSystemEvent", function(p7, u8) -- Line: 50
    -- upvalues: reinitBeequips (copy), u6 (copy), ClientStatCache (copy), ClientStatCache2 (copy)
    local ClientStatCache3 = require(game.ReplicatedStorage.ClientStatCache);
    ClientStatCache3:Get();

    if p7 == "CacheReset" then
        ClientStatCache3:FullReset(u8);
        reinitBeequips(u8);
        require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager).UpdateAll();
        require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).FullUpdate();
        require(game.ReplicatedStorage.Gui.QuestMenu).Update();
        require(game.ReplicatedStorage.Gui.EggMenu).Update();
        require(game.ReplicatedStorage.Gui.CubMenu).Update();
        require(game.ReplicatedStorage.Gui.ShopMenu).Update();

        if u6 then
            require(game.ReplicatedStorage.Gui.RetroChallengeGui).Refresh();
        end;
    elseif p7 == "CacheResetStat" then
        ClientStatCache:Get();
        local Path = u8.Path;
        ClientStatCache2:Set(Path, u8.Value);

        if Path == nil or u8.UpdatesBeequips then
            reinitBeequips(u8);
        end;

        if Path == nil or u8.UpdatesStickers then
            local Stickers = require(game.ReplicatedStorage.Stickers);
            local v9 = ClientStatCache2:Get();
            Stickers.InitializePlayerStatClasses(v9);
        end;

        if u8.UpdateQuestMenu then
            require(game.ReplicatedStorage.Gui.QuestMenu).Update();
        end;

        if u8.UpdateEggMenu then
            require(game.ReplicatedStorage.Gui.EggMenu).Update();
        end;

        if u8.UpdateCubMenu then
            require(game.ReplicatedStorage.Gui.CubMenu).Update();
        end;

        if u8.UpdateBeequipsMenus then
            require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager).UpdateAll();
        end;

        if u8.UpdateStickerMenus then
            require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).FullUpdate();
        end;
    elseif p7 == "FullCacheReset" then
        ClientStatCache2:FullReset(u8);
        reinitBeequips(u8);
        local Stickers = require(game.ReplicatedStorage.Stickers);
        local v10 = ClientStatCache2:Get();
        Stickers.InitializePlayerStatClasses(v10);
        require(game.ReplicatedStorage.Gui.QuestMenu).Update();
        require(game.ReplicatedStorage.Gui.EggMenu).Update();
        require(game.ReplicatedStorage.Gui.CubMenu).Update();
        require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager).UpdateAll();
        require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).FullUpdate();

        if u6 then
            require(game.ReplicatedStorage.Gui.RetroChallengeGui).Refresh();
        end;
    elseif p7 == "FileSwitched" then
        local function step(p11, p12) -- Line: 188
            local success, result = pcall(p12);

            if not success then
                warn("FileSwitched: " .. p11 .. " failed: " .. tostring(result));
            end;
        end;

        local success, result = pcall(function() -- Line: 196
            require(game.ReplicatedStorage.Gui.QuestMenu.QuestMenuData).FileSwitched();
        end);

        if not success then
            warn("FileSwitched: " .. "the quest layout" .. " failed: " .. tostring(result));
        end;

        local success2, result2 = pcall(function() -- Line: 199
            -- upvalues: ClientStatCache2 (ref), u8 (copy)
            ClientStatCache2:FullReset(u8);
        end);

        if not success2 then
            warn("FileSwitched: " .. "the stat cache" .. " failed: " .. tostring(result2));
        end;

        local success3, result3 = pcall(function() -- Line: 200
            -- upvalues: reinitBeequips (ref), u8 (copy)
            reinitBeequips(u8);
        end);

        if not success3 then
            warn("FileSwitched: " .. "the beequips" .. " failed: " .. tostring(result3));
        end;

        local success4, result4 = pcall(function() -- Line: 201
            -- upvalues: u8 (copy), ClientStatCache2 (ref)
            local Stickers = require(game.ReplicatedStorage.Stickers);
            local v13 = ClientStatCache2:Get();
            Stickers.InitializePlayerStatClasses(v13);
        end);

        if not success4 then
            warn("FileSwitched: " .. "the stickers" .. " failed: " .. tostring(result4));
        end;

        local success5, result5 = pcall(function() -- Line: 202
            require(game.ReplicatedStorage.Gui.QuestMenu).Update();
        end);

        if not success5 then
            warn("FileSwitched: " .. "the Quests menu" .. " failed: " .. tostring(result5));
        end;

        local success6, result6 = pcall(function() -- Line: 203
            require(game.ReplicatedStorage.Gui.EggMenu).Update();
        end);

        if not success6 then
            warn("FileSwitched: " .. "the Eggs menu" .. " failed: " .. tostring(result6));
        end;

        local success7, result7 = pcall(function() -- Line: 204
            require(game.ReplicatedStorage.Gui.CubMenu).Update();
        end);

        if not success7 then
            warn("FileSwitched: " .. "the Cub menu" .. " failed: " .. tostring(result7));
        end;

        local success8, result8 = pcall(function() -- Line: 205
            require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager).UpdateAll();
        end);

        if not success8 then
            warn("FileSwitched: " .. "the Beequip menus" .. " failed: " .. tostring(result8));
        end;

        local success9, result9 = pcall(function() -- Line: 206
            require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).FullUpdate();
        end);

        if not success9 then
            warn("FileSwitched: " .. "the Sticker Book" .. " failed: " .. tostring(result9));
        end;

        local success10, result10 = pcall(function() -- Line: 207
            require(game.ReplicatedStorage.Gui.ShopMenu).Update();
        end);

        if not success10 then
            warn("FileSwitched: " .. "the Shop menu" .. " failed: " .. tostring(result10));
        end;

        if u6 then
            local success11, result11 = pcall(function() -- Line: 209
                require(game.ReplicatedStorage.Gui.RetroChallengeGui).Refresh();
            end);

            if not success11 then
                warn("FileSwitched: " .. "the retro challenge" .. " failed: " .. tostring(result11));
            end;
        end;

        local success11, result11 = pcall(function() -- Line: 213
            local Active = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();

            if Active then
                Active:ClientLoad();
            end;
        end);

        if not success11 then
            warn("FileSwitched: " .. "the hotbar" .. " failed: " .. tostring(result11));
        end;

        local success12, result12 = pcall(function() -- Line: 220
            require(game.ReplicatedStorage.NPCs).UpdateAlerts(true);
        end);

        if not success12 then
            warn("FileSwitched: " .. "the NPCs" .. " failed: " .. tostring(result12));
        end;
    elseif p7 == "AlertShopMenu" then
        require(game.ReplicatedStorage.Gui.ShopMenu).Alert();
    end;
end);

return {};