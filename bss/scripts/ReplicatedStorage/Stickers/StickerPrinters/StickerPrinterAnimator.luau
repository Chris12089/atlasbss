-- Decompiled with Potassium's decompiler.

local u1 = {
    IsAnimating = false
};
local u2 = nil;
local u3 = nil;
local u4 = nil;

function u1.RunTest(p5, p6, p7) -- Line: 19
    -- upvalues: u1 (copy)
    task.wait(2);

    while true do
        u1.Animate(p5, p6, p7);
        task.wait(9);
    end;
end;

function u1.Animate(u8, p9, u10, p11) -- Line: 32
    -- upvalues: u1 (copy), u2 (ref), u3 (ref), u4 (ref)
    if u1.IsAnimating then
        return false;
    end;

    u1.IsAnimating = true;
    require(game.ReplicatedStorage.Stickers.StickerPrinters).HideGui();
    local StickerTypes = require(game.ReplicatedStorage:FindFirstChild("StickerTypes", true));
    local StickerPrinterPools = require(game.ReplicatedStorage:FindFirstChild("StickerPrinterPools", true));
    local RandomPools = require(game.ReplicatedStorage:FindFirstChild("RandomPools", true));
    local StickerPool = StickerPrinterPools.Get(p9).StickerPool;
    local Random_new_ret = Random.new(p11);

    local function getNum() -- Line: 50
        -- upvalues: Random_new_ret (copy)
        return Random_new_ret:NextNumber();
    end;

    local function getStickerImg() -- Line: 54
        -- upvalues: RandomPools (copy), StickerPool (copy), getNum (copy), StickerTypes (copy)
        local v12 = RandomPools.SelectFromMap(StickerPool, getNum);

        return StickerTypes.Get(v12).Image, v12;
    end;

    local StickerRoll = u8:FindFirstChild("StickerRoll", true);
    local u13 = {};

    for i = 1, 6 do
        u13[i] = StickerRoll:FindFirstChild("StickerPart" .. i, true);
        local _ = i;
    end;

    local PrintModel = u8:FindFirstChild("PrintModel", true);

    if not u2 then
        u2 = StickerRoll.PrimaryPart.CFrame;
        u3 = PrintModel.PrimaryPart.CFrame;
        local PaperPartEnd = u8:FindFirstChild("PaperPartEnd", true);
        u4 = PaperPartEnd.CFrame;
        PaperPartEnd:Destroy();
    end;

    PrintModel:SetPrimaryPartCFrame(u3);
    local PrintedDecal = u8:FindFirstChild("PrintedDecal", true);
    PrintedDecal.Transparency = 1;
    local _, _, _ = u2:ToOrientation();
    local u14 = 1;
    local u15 = math.random() * 0.08 - 0.04;
    local ClickSound = u8:FindFirstChild("ClickSound", true);

    local function setSpin(p16) -- Line: 102
        -- upvalues: u14 (ref), ClickSound (copy), u10 (copy), StickerTypes (copy), RandomPools (copy), StickerPool (copy), getNum (copy), u13 (copy), u15 (copy), StickerRoll (copy), u2 (ref)
        local v17 = p16 % 1;
        local v18 = math.floor(v17 / 0.16666666666666666) + 1;

        if v18 ~= u14 then
            u14 = v18;
            local v19 = (v18 - 1 + 4) % 6 + 1;
            ClickSound:Play();
            local v20;

            if p16 > 4 and v19 == 1 then
                v20 = StickerTypes.Get(u10).Image;
            else
                local v21 = RandomPools.SelectFromMap(StickerPool, getNum);
                v20 = StickerTypes.Get(v21).Image;
            end;

            local v22 = u13[v19];
            v22.Decal.Texture = v20;
            v22.Decal.Transparency = 0;
        end;

        StickerRoll:SetPrimaryPartCFrame(u2 * CFrame.Angles(0, (v17 + u15) % 1 * 2 * 3.141592653589793, 0));
    end;

    local NumberTween = require(game.ReplicatedStorage.NumberTween);
    NumberTween.new({
        Start = 0,
        Goal = 5,
        Dur = 5,
        EasingStyle = Enum.EasingStyle.Circular,
        EasingDir = Enum.EasingDirection.Out,
        OnUpdate = setSpin,

        OnComplete = function() -- Line: 154, Name: OnComplete
            -- upvalues: setSpin (copy), u8 (copy), PrintedDecal (copy), u13 (copy), NumberTween (copy), u3 (ref), u4 (ref), PrintModel (copy), u1 (ref)
            setSpin(1);
            u8:FindFirstChild("PrintSound", true):Play();
            task.wait(0.25);
            PrintedDecal.Texture = u13[1].Decal.Texture;
            PrintedDecal.Transparency = 0;
            NumberTween.new({
                Start = 0,
                Goal = 1,
                Dur = 0.5,
                EasingStyle = Enum.EasingStyle.Elastic,
                EasingDir = Enum.EasingDirection.Out,

                OnUpdate = function(p23) -- Line: 172, Name: OnUpdate
                    -- upvalues: u3 (ref), u4 (ref), PrintModel (ref)
                    PrintModel:SetPrimaryPartCFrame((u3:Lerp(u4, p23)));
                end,

                OnComplete = function() -- Line: 176, Name: OnComplete
                    -- upvalues: NumberTween (ref), u4 (ref), u3 (ref), PrintModel (ref), u1 (ref)
                    task.wait(1.5);
                    NumberTween.new({
                        Start = 0,
                        Goal = 1,
                        Dur = 0.125,
                        EasingStyle = Enum.EasingStyle.Quad,
                        EasingDir = Enum.EasingDirection.Out,

                        OnUpdate = function(p24) -- Line: 184, Name: OnUpdate
                            -- upvalues: u4 (ref), u3 (ref), PrintModel (ref)
                            PrintModel:SetPrimaryPartCFrame((u4:Lerp(u3, p24)));
                        end,

                        OnComplete = function() -- Line: 188, Name: OnComplete
                            -- upvalues: u1 (ref)
                            u1.IsAnimating = false;
                        end
                    }):Play();
                end
            }):Play();
        end
    }):Play();
end;

return u1;