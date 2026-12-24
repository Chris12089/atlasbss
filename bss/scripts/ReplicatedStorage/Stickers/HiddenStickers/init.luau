-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {};

function u1.ClientInit() -- Line: 6
    -- upvalues: u2 (copy), u1 (copy)
    local Events = require(game.ReplicatedStorage.Events);
    Events.ClientListen("HiddenStickerEvent", function(p3) -- Line: 11
        -- upvalues: u2 (ref), u1 (ref), Events (copy)
        local ID = p3.ID;
        local CFrame = p3.CFrame;

        if not CFrame then
            for i, v in ipairs(u2) do
                if v.ID == ID then
                    v.Part:Destroy();
                    table.remove(u2, i);

                    return;
                end;
            end;

            return;
        end;

        local Type = p3.Type;
        local v4 = require(game.ReplicatedStorage.Stickers.StickerTypes).Get(Type);

        for _, v in ipairs(u2) do
            if v.ID == ID then
                local Part = v.Part;
                Part.CFrame = CFrame;
                Part.Decal.Texture = v4.Image;
                Part.Position = CFrame.Position;
                local ClickDetector = Part:FindFirstChild("ClickDetector");

                if ClickDetector and Type == "Seeker" then
                    if not u1.HasStickerSeekerEquipped() then
                        ClickDetector.MaxActivationDistance = 0;
                        Part.Decal.Transparency = 1;

                        return;
                    end;

                    ClickDetector.MaxActivationDistance = 50;
                    Part.Decal.Transparency = 0;
                end;

                return;
            end;
        end;

        local v5 = script.HiddenStickerPart:Clone();
        v5.Parent = workspace.HiddenStickers;
        v5.CFrame = CFrame;
        v5.Decal.Texture = v4.Image;
        v5.Position = CFrame.Position;
        local ClickDetector = Instance.new("ClickDetector");
        ClickDetector.Name = "ClickDetector";
        ClickDetector.Parent = v5;
        ClickDetector.MaxActivationDistance = 50;
        ClickDetector.MouseClick:Connect(function() -- Line: 80
            -- upvalues: Events (ref), ID (copy)
            Events.ClientCall("HiddenStickerEvent", ID);
        end);

        if Type == "Seeker" and not u1.HasStickerSeekerEquipped() then
            ClickDetector.MaxActivationDistance = 0;
            v5.Decal.Transparency = 1;
        end;

        table.insert(u2, {
            Type = Type,
            ID = ID,
            Part = v5
        });
    end);
end;

function u1.HasStickerSeekerEquipped() -- Line: 111
    local v6 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if v6 then
        return v6.EquippedCollector == "Sticker-Seeker";
    end;

    return false;
end;

function u1.ShowSeekerStickers() -- Line: 121
    -- upvalues: u2 (copy)
    for _, v in ipairs(u2) do
        if v.Type == "Seeker" and v.Part then
            v.Part.Decal.Transparency = 0;
            local ClickDetector = v.Part:FindFirstChild("ClickDetector");

            if ClickDetector then
                ClickDetector.MaxActivationDistance = 50;
            end;
        end;
    end;
end;

function u1.HideSeekerStickers() -- Line: 135
    -- upvalues: u2 (copy)
    for _, v in ipairs(u2) do
        if v.Type == "Seeker" and v.Part then
            v.Part.Decal.Transparency = 1;
            local ClickDetector = v.Part:FindFirstChild("ClickDetector");

            if ClickDetector then
                ClickDetector.MaxActivationDistance = 0;
            end;
        end;
    end;
end;

return u1;