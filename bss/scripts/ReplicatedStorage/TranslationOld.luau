-- Decompiled with Potassium's decompiler.

local u1 = {};
local LocalizationService = game:GetService("LocalizationService");
local u2 = nil;
u1.Translator = nil;
u1.IsEnglish = true;
u1.LocaleId = "en-us";

function u1.GetTranslator() -- Line: 11
    -- upvalues: u2 (ref), LocalizationService (copy), u1 (copy)
    if u2 then
        return u2;
    end;

    local success, result = pcall(function() -- Line: 15
        -- upvalues: LocalizationService (ref)
        return LocalizationService:GetTranslatorForPlayerAsync(game.Players.LocalPlayer);
    end);

    if not success then
        return nil;
    end;

    u2 = result;
    u1.Translator = u2;
    u1.LocaleId = u2.LocaleId;
    u1.IsEnglish = u2.LocaleId == "en-us";
end;

function u1.Translate(p3, p4) -- Line: 30
    -- upvalues: u1 (copy), u2 (ref)
    if u1.IsEnglish then
        return p3;
    end;

    if p3 then
        return u2:Translate(p4 or game, p3);
    end;

    return nil;
end;

u1.GetTranslator();

return u1;