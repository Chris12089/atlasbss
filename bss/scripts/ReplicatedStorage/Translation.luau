-- Decompiled with Potassium's decompiler.

local u1 = {};
local LocalizationService = game:GetService("LocalizationService");
local u2 = nil;
local u3 = false;
local u4 = false;
local u5 = false;

local function queueRetry() -- Line: 26
    -- upvalues: u5 (ref), u2 (ref), u1 (copy)
    if u5 then
        return;
    end;

    u5 = true;
    task.delay(10, function() -- Line: 33
        -- upvalues: u2 (ref), u1 (ref), u5 (ref)
        if not u2 then
            u1.LoadTranslator();
        end;

        u5 = false;
    end);
end;

u1.Translator = nil;
u1.IsEnglish = true;
u1.LocaleId = "en-us";

function u1.LoadTranslator() -- Line: 46
    -- upvalues: u3 (ref), LocalizationService (copy), u4 (ref), u2 (ref), u1 (copy)
    if u3 then
        return nil;
    end;

    u3 = true;
    local success, result = pcall(function() -- Line: 56
        -- upvalues: LocalizationService (ref)
        return LocalizationService:GetTranslatorForPlayerAsync(game.Players.LocalPlayer);
    end);

    if not success then
        u3 = false;
        u4 = true;

        return nil;
    end;

    u2 = result;
    u1.Translator = u2;
    u1.LocaleId = u2.LocaleId;
    u1.IsEnglish = u2.LocaleId == "en-us";
    u3 = false;

    return u2;
end;

function u1.GetTranslator() -- Line: 79
    -- upvalues: u2 (ref), u4 (ref), u5 (ref), u1 (copy)
    if u2 then
        return u2;
    end;

    if u4 then
        if not u5 then
            u5 = true;
            task.delay(10, function() -- Line: 33
                -- upvalues: u2 (ref), u1 (ref), u5 (ref)
                if not u2 then
                    u1.LoadTranslator();
                end;

                u5 = false;
            end);
        end;

        return nil;
    end;

    u1.LoadTranslator();

    return u2;
end;

function u1.Translate(u6, p7) -- Line: 98
    -- upvalues: u1 (copy)
    local Translator = u1.GetTranslator();

    if not Translator then
        return u6;
    end;

    if u1.IsEnglish then
        return u6;
    end;

    if not u6 then
        return nil;
    end;

    local u8 = p7 or game;
    local u9 = u6;
    local success, _ = pcall(function() -- Line: 107
        -- upvalues: u9 (ref), Translator (copy), u8 (ref), u6 (copy)
        u9 = Translator:Translate(u8, u6);
    end);

    if success then
        return u9;
    end;

    return u6;
end;

return u1;