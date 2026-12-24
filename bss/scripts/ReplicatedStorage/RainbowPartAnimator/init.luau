-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;
local u3 = nil;
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 124);
local u4 = 0;

local function checkReduceStrobing() -- Line: 24
    return require(game.ReplicatedStorage.ClientStatTools).GetSetting("HideGlitchFX", false);
end;

local function adjustHueSpeed(p5, p6) -- Line: 31
    return p6;
end;

function u1.Init() -- Line: 45
    -- upvalues: u1 (copy)
    require(game.ReplicatedStorage.Events).ClientListen("AddRainbowPart", function(p7, p8) -- Line: 48
        -- upvalues: u1 (ref)
        u1.AddPart(p7, p8);
    end);

    local function tagMakeParentRainbow(p9) -- Line: 53
        -- upvalues: u1 (ref)
        if p9.Name == "RainbowTag" then
            local Parent = p9.Parent;

            if Parent and Parent:IsA("BasePart") then
                print("client made sprout rainbow");
                u1.AddPart(Parent, {
                    SkipParticles = false
                });
            end;
        end;
    end;

    local Sprouts = workspace:WaitForChild("Sprouts");
    Sprouts.DescendantAdded:Connect(tagMakeParentRainbow);

    for _, child in ipairs(Sprouts:GetChildren()) do
        if child:FindFirstChild("RainbowTag") then
            u1.AddPart(child, {
                SkipParticles = false
            });
        end;
    end;
end;

function u1.Update(p10) -- Line: 75
    -- upvalues: u2 (ref), u4 (ref), Color3_fromRGB_ret (copy), u3 (ref)
    if not u2 then
        return;
    end;

    local v11 = script.AnimSpeed.Value * p10;

    if require(game.ReplicatedStorage.ClientStatTools).GetSetting("HideGlitchFX", false) then
        v11 = v11 * 0.2;
    end;

    u4 = (u4 + v11) % 1;
    local Value = script.Intensity.Value;
    local v12 = Color3_fromRGB_ret:Lerp(Color3.fromHSV(u4, Value, Value), 0.9);
    local v13 = 0;

    for i, _ in pairs(u2) do
        i.Color = v12;
        v13 = v13 + 1;
    end;

    if v13 <= 0 then
        u2 = nil;
        u3:Disconnect();
    end;
end;

function u1.AddPart(u14, p15) -- Line: 119
    -- upvalues: u2 (ref), u3 (ref), u1 (copy)
    if u2 == nil then
        u2 = {};
        u3 = game:GetService("RunService").RenderStepped:Connect(u1.Update);
    elseif u2[u14] then
        return;
    end;

    u2[u14] = p15 or {};

    if not (p15 and p15.SkipParticles) then
        for _, child in ipairs(script.Particles:GetChildren()) do
            child:Clone().Parent = u14;
        end;
    end;

    u14.Destroying:Connect(function() -- Line: 139
        -- upvalues: u1 (ref), u14 (copy)
        u1.RemovePart(u14);
    end);
end;

function u1.RemovePart(p16) -- Line: 145
    -- upvalues: u2 (ref)
    if not u2 then
        return;
    end;

    u2[p16] = nil;
end;

return u1;