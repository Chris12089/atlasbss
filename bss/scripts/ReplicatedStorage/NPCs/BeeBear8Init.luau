-- Decompiled with Potassium's decompiler.

local function taskHelpBears(p1) -- Line: 3
    return {
        Type = "Have Items",
        Item = "Xmas2025Tracker",
        Amount = p1,
        DescriptionOverride = "Help " .. p1 .. " Characters Prepare for Beesmas.\n"
    };
end;

local function taskOpenGifts(p2) -- Line: 13
    local v3 = "Gift Box";

    if p2 ~= 1 then
        v3 = v3 .. "es";
    end;

    return {
        Type = "Have Items",
        Item = "Xmas2024GiftBox",
        Amount = p2,
        DescriptionOverride = "Open " .. p2 .. " " .. v3 .. " around the map."
    };
end;

local function taskPurchaseBundles(p4) -- Line: 31
    return {
        Type = "Purchase Bee Bear\'s Catalog Items",
        Amount = p4
    };
end;

return function(u5) -- Line: 44, Name: init
    local Value = game.ReplicatedStorage.Xmas2024BDeadline.Value;
    u5.DisplayName = "Bee Bear";
    u5.Expiration = Value;
    local u6 = 0;

    local function pushEvent(p7) -- Line: 56
        -- upvalues: u6 (ref), Value (copy), u5 (copy)
        if p7.Quest then
            u6 = u6 + 1;
            p7.Quest.Name = "BeeBear24B_" .. u6;
            p7.Quest.Expiration = Value;
            p7.Quest.Theme = "Xmas";
        end;

        u5:AddEvent(p7);
    end;

    u5:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "Ho ho ho ho hooo! Beesmas is HERE...\nor is it.", "Onett is \"soft launching\" this update while he goes to dinner with his family.", "That means the other bears are ready for you! And the Gift Boxes and my generous Bee Bear\'s Catalog is as well.", "But poor little ol Bee Bear himself is sadly not... you will have to come back tomorrow for MY jolly quests!", "And do be sure to come back Saturday, because that\'s when the x2 Honeyday Event starts!", "Ho hoooo! GET READY FOR MAGIC!" }
        }
    });
end;