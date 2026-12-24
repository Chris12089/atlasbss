-- Decompiled with Potassium's decompiler.

local u1 = {};
local LocalizationService = game:GetService("LocalizationService");
local u2 = nil;
local u3 = false;
local u4 = false;
u1.Translator = nil;
u1.IsEnglish = true;
u1.LocaleId = "en-us";

function u1.LoadTranslator() -- Line: 14
    -- upvalues: u3 (ref), LocalizationService (copy), u4 (ref), u2 (ref), u1 (copy)
    if u3 then
        return nil;
    end;

    u3 = true;
    local success, result = pcall(function() -- Line: 24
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

function u1.GetTranslator() -- Line: 47
    -- upvalues: u2 (ref), u1 (copy)
    if u2 then
        return u2;
    end;

    u1.LoadTranslator();

    return u2;
end;

function u1.Translate(u5, p6) -- Line: 59
    -- upvalues: u1 (copy)
    local Translator = u1.GetTranslator();

    if not Translator then
        return u5;
    end;

    if u1.IsEnglish then
        return u5;
    end;

    if not u5 then
        return nil;
    end;

    local u7 = p6 or game;
    local u8 = u5;
    local success, _ = pcall(function() -- Line: 68
        -- upvalues: u8 (ref), Translator (copy), u7 (ref), u5 (copy)
        u8 = Translator:Translate(u7, u5);
    end);

    if success then
        return u8;
    end;

    return u5;
end;

return u1;