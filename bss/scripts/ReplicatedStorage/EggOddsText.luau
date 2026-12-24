-- Decompiled with Potassium's decompiler.

local u1 = {};
local Translation = require(game.ReplicatedStorage.Translation);
local u2 = {
    SeeChances = "See Chances",
    ChancesTitle = "%s Chances",
    NoteEggReroll = "These odds are for using this egg on an empty hive slot. If used on an existing bee, it will not hatch into that same bee type. It rolls again instead, which makes every other bee slightly more likely.",
    NoteJellyReroll = "These are the base odds. %s always changes a bee into a different type. If it chooses the bee\'s rarity and lands on its current type, it rolls again from the start, which makes every other bee slightly more likely.",
    NoteGifted = "Each result also has a %s chance of being Gifted.",
    NoteMutation = "Each use also has a %s chance of giving the bee a random mutation, or %s if the bee is Radioactive.",
    NoteRounded = "Percentages are rounded and add up to 100%%.",
    NoteStarHive = "These odds are based on the bees in your hive right now. They are decided when the egg hatches, so they will change if your hive changes before you use it.",
    NoteStarPool = "Hatches into a Gifted bee type you don\'t currently have in your hive. Event bees are not included.",
    NoteStarZero = "Bees shown at 0%% are already Gifted in your hive.",
    NoteStarWeights = "All eligible bees are equally likely, except for Mythic bees, which are each %s times less likely than any other bee. If only Mythic bees remain, they are all equally likely.",
    NoteStarAllOwned = "If your hive already has every one of these bees Gifted, any of them can hatch, following the same rules.",
    RoyalJellyDescription = "Transforms a bee into a random Rare, Epic, Legendary, or Mythic."
};
local u3 = {
    SeeChances = "확률 보기",
    ChancesTitle = "%s 확률",
    NoteEggReroll = "이 확률은 벌집의 빈 칸에 이 알을 사용할 때 기준입니다. 이미 벌이 있는 칸에 사용하면 그 벌과 같은 종류로는 부화하지 않습니다. 같은 종류가 나오면 다시 뽑으므로, 다른 모든 벌의 확률이 약간 높아집니다.",
    NoteJellyReroll = "기본 확률입니다. %s 벌을 항상 다른 종류로 바꿉니다. 현재 벌과 같은 등급이 선택되고 현재 종류가 나오면 처음부터 다시 뽑으므로, 다른 모든 벌의 확률이 약간 높아집니다.",
    NoteGifted = "어떤 벌이 나오든 %s 확률로 특출난 벌이 됩니다.",
    NoteMutation = "사용할 때마다 %s 확률로 벌에게 무작위 돌연변이가 생깁니다. 벌이 방사능 상태라면 확률은 %s입니다.",
    NoteRounded = "표시된 확률은 반올림한 값이며, 합계는 100%%입니다.",
    NoteStarHive = "이 확률은 현재 벌집에 있는 벌을 기준으로 합니다. 확률은 알이 부화할 때 결정되므로, 사용하기 전에 벌집이 바뀌면 확률도 달라집니다.",
    NoteStarPool = "현재 벌집에 없는 종류의 특출난 벌로 부화합니다. 이벤트 벌은 포함되지 않습니다.",
    NoteStarZero = "0%%로 표시된 벌은 이미 벌집에 특출난 벌로 있습니다.",
    NoteStarWeights = "해당되는 벌은 모두 확률이 같습니다. 단, 신화 벌은 각각 다른 벌보다 확률이 %s배 낮습니다. 신화 벌만 남은 경우에는 남은 신화 벌의 확률이 모두 같습니다.",
    NoteStarAllOwned = "벌집에 이 벌들이 모두 특출난 벌로 이미 있다면, 같은 규칙에 따라 이 중 어떤 벌이든 부화할 수 있습니다.",
    RoyalJellyDescription = "벌을 무작위 레어, 에픽, 전설 또는 신화 벌로 변신시킵니다."
};
local u4 = {
    Silver = "은색 알",
    Gold = "황금 알",
    Diamond = "다이아몬드 알",
    Star = "별의 알",
    Mythic = "신화 알",
    RoyalJelly = "로열 젤리"
};
local u5 = {
    RoyalJelly = "로열 젤리는"
};
local u6 = {
    Common = "일반 벌",
    Rare = "레어 벌",
    Epic = "에픽 벌",
    Legendary = "전설 벌",
    Mythic = "신화 벌"
};
local u7 = {
    ["Star Egg"] = {
        Description = "항상 현재 벌집에\n없는 특출난 벌로 부화합니다!",
        Subtext = "(플레이어당 5개 제한)"
    },
    ["Royal Jelly"] = {
        Subtext = "(레어 69.996%, 에픽 27%, 전설 3%, 신화 0.004%)"
    }
};

if game:GetService("RunService"):IsClient() then
    task.spawn(Translation.GetTranslator);
end;

function u1.IsKorean() -- Line: 85
    -- upvalues: Translation (copy)
    local LocalPlayer = game:GetService("Players").LocalPlayer;

    if not LocalPlayer then
        return false;
    end;

    local Translator = Translation.Translator;
    local v8;

    if Translator then
        v8 = Translator.LocaleId;
    else
        v8 = LocalPlayer.LocaleId;
    end;

    local string_lower_ret = string.lower(v8);

    return string.sub(string_lower_ret, 1, 2) == "ko";
end;

function u1.Get(p9, ...) -- Line: 98
    -- upvalues: u1 (copy), u3 (copy), u2 (copy)
    local v10;

    if u1.IsKorean() then
        v10 = u3[p9];
    else
        v10 = u2[p9];
    end;

    return string.format(v10, ...);
end;

function u1.GetEggName(p11, p12) -- Line: 106
    -- upvalues: u1 (copy), u4 (copy)
    if u1.IsKorean() then
        return u4[p11] or p12;
    end;

    return p12;
end;

function u1.GetEggSubject(p13, p14) -- Line: 117
    -- upvalues: u1 (copy), u5 (copy)
    if u1.IsKorean() then
        return u5[p13] or u1.GetEggName(p13, p14) .. "은(는)";
    end;

    return p14;
end;

function u1.GetRarityHeader(p15) -- Line: 130
    -- upvalues: u1 (copy), u6 (copy)
    if u1.IsKorean() and u6[p15] then
        return u6[p15];
    end;

    return p15 .. " Bees";
end;

function u1.GetDealText(p16) -- Line: 141
    -- upvalues: u1 (copy), u7 (copy)
    if u1.IsKorean() then
        return u7[p16];
    end;

    return nil;
end;

return u1;