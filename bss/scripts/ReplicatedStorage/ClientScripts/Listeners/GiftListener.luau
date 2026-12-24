-- Decompiled with Potassium's decompiler.

local v1 = {};
local Events = require(game.ReplicatedStorage.Events);
local Translate = require(game.ReplicatedStorage.Translate);

local function dealIcon(u2) -- Line: 34
    local u3 = nil;
    pcall(function() -- Line: 36
        -- upvalues: u2 (copy), u3 (ref)
        local v4 = require(game.ReplicatedStorage.RobuxDeals)[u2];

        if v4 and type(v4.Icon) == "string" then
            u3 = v4.Icon;
        end;
    end);

    return u3;
end;

local function onGift(p5, p6, u7, p8, p9) -- Line: 52
    -- upvalues: Translate (copy)
    if type(p5) ~= "string" then
        return;
    end;

    if type(p6) ~= "string" then
        p6 = p5;
    end;

    if type(p9) ~= "string" then
        if type(u7) == "string" then
            local u10 = nil;
            pcall(function() -- Line: 36
                -- upvalues: u7 (copy), u10 (ref)
                local v11 = require(game.ReplicatedStorage.RobuxDeals)[u7];

                if v11 and type(v11.Icon) == "string" then
                    u10 = v11.Icon;
                end;
            end);
            p9 = u10;
        else
            p9 = nil;
        end;
    end;

    local v12 = {};

    if type(p8) == "table" then
        for i, v in ipairs(p8) do
            if i > 60 then
                break;
            end;

            if type(v) == "table" and type(v.Category) == "string" then
                local v13 = {
                    Category = v.Category
                };
                local v14;

                if type(v.Type) == "string" then
                    v14 = v.Type;
                else
                    v14 = nil;
                end;

                v13.Type = v14;
                v13.Amount = type(v.Amount) ~= "number" and 1 or v.Amount;
                v13.PopUpIcon = p9;
                table.insert(v12, v13);
            end;
        end;
    end;

    if #v12 == 0 and p9 then
        table.insert(v12, {
            Category = "Gift",
            Amount = 1,
            PopUpIcon = p9
        });
    end;

    local v15 = Translate("From");
    local v16 = {};

    if p6 ~= p5 then
        table.insert(v16, v15 .. " " .. p5 .. " (@" .. p6 .. ")");
    end;

    table.insert(v16, v15 .. " " .. p5);
    require(game.ReplicatedStorage.Gui.RewardsSidePopUp).Push(v12, Translate("Gift Received!"), v16);
end;

local success, result = pcall(function() -- Line: 104
    -- upvalues: Events (copy), onGift (copy)
    Events.ClientListen("GiftReceived", onGift);
end);

if not success then
    warn("GiftListener: not listening for gifts (" .. tostring(result) .. ")");
end;

return v1;