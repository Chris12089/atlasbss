-- Decompiled with Potassium's decompiler.

local v1 = {};
local PlaceInfo = require(game.ReplicatedFirst.PlaceInfo);
local u2 = PlaceInfo.ExperienceName == "Public Test Realm" and true or PlaceInfo.ExperienceName == "Buzz";
local v3, u4;

if u2 then
    v3 = 20;
    u4 = 10;
else
    v3 = 79200;
    u4 = 600;
end;

v1.CLAIM_COOLDOWN = v3;
v1.PLACEMENT_COOLDOWN = u4;
v1.PLACE_CD_TAG = "PubStickerPlace";
v1.CLAIM_CD_TAG = "PubStickerClaim";
v1.CANVAS_ID = 3;

function v1.ConfirmClientPlacement(p5, p6) -- Line: 27
    -- upvalues: u2 (copy), u4 (ref)
    if p6 then
        p6.HiddenForPopUp = true;
        p6.Obj.Visible = false;
    end;

    if not u2 then
        local TradeStatRequirements = require(game.ReplicatedStorage.TradeStatRequirements);

        if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(TradeStatRequirements) then
            require(game.ReplicatedStorage.Gui.MessagePromptBox).Show(
                "You must have the following badges to place a Sticker on the board: Playtime Cadet, Ability Cadet, and Battle Hotshot.",
                true
            );

            return false;
        end;
    end;

    local v7, v8 = require(game.ReplicatedStorage.ClientStatTools).CheckCooldown("PubStickerPlace", u4);

    if not v7 then
        local v9 = u4 - (require(game.ReplicatedStorage.OsTime)() - v8);
        local math_max_ret = math.max(v9, 1);
        local v10 = "You must wait to place another Sticker on the board (" .. require(game.ReplicatedStorage.TimeString)(math_max_ret) .. " remaining).";
        require(game.ReplicatedStorage.Gui.MessagePromptBox).Show(v10);

        return false;
    end;

    if p5:GetDupeFlag() then
        require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("This Sticker is flagged as a duplicate and cannot be given away.");

        return false;
    end;

    if not p5:GetValidatedFlag() then
        require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("This Sticker is waiting to be validated by the server. Please try again later.");

        return false;
    end;

    if p5:IsTradeRestricted() then
        require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("This Sticker is above its trade limit, and cannot be given away.");

        return false;
    end;

    local v11 = "⚠️ Stick the " .. p5:GetDisplayName() .. " to the Sticker Board? It will be permanently removed from your inventory. ⚠️";
    local QuestionBox = require(game.ReplicatedStorage.Gui.QuestionBox);

    if not QuestionBox.Ask(v11) then
        return false;
    end;

    local CosmeticType = p5:GetCosmeticType();

    if CosmeticType ~= "Sticker" then
        if not QuestionBox.Ask("⚠️ You are trying to stick a " .. CosmeticType .. " to the board. Proceed? ⚠️") then
            return false;
        end;

        local v12 = "⚠️ Are you ABSOLUTELY sure? This cannot be undone. Donate " .. p5:GetDisplayName() .. " to the board? ⚠️";

        if not QuestionBox.Ask(v12) then
            return false;
        end;
    end;

    return true;
end;

return v1;