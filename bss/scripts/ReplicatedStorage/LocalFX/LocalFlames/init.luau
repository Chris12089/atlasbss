-- Decompiled with Potassium's decompiler.

local u1 = {};
local PlayerFlames = workspace:WaitForChild("PlayerFlames");
u1.ActiveFlames = nil;
local v2 = {};
local u3 = {};
local u4 = {};

for i = 1, 12 do
    v2[i] = {};
    u3[i] = -1;
    local _ = i;
end;

u1.ActiveFlames = v2;
local u5 = {
    Flame = {
        Rate = 12,
        Speed = 21,
        Size = 1.75
    },
    Smoke = {
        Rate = 16,
        Speed = 8
    }
};
local u6 = {
    Flame = {
        Rate = 10,
        Speed = 6,
        Size = 1.4
    },
    Smoke = {
        Rate = 8,
        Speed = 3
    }
};
local u7 = u6;
local u8 = u5;
local u9 = {};
local u10 = true;
local u11 = -1;
local u12 = {
    Flame = {
        Rate = 6,
        Speed = 21,
        Size = 1.75
    },
    Smoke = {
        Rate = 16,
        Speed = 8
    }
};
local u13 = nil;
local u14 = {};
local u15 = {
    Flame = {
        Rate = 4.5,
        Speed = 6,
        Size = 1.4
    },
    Smoke = {
        Rate = 10,
        Speed = 3
    }
};

for i = 0, 10 do
    u9[i] = NumberRange.new(i);
    local _ = i;
end;

local u16 = -1;

function u1.UpdateQualityLevel(p17) -- Line: 130
    -- upvalues: u16 (ref), u6 (ref), u15 (copy), u7 (copy), u5 (ref), u12 (copy), u8 (copy), u13 (ref), u9 (copy), u14 (copy)
    u16 = p17;
    local math_clamp_ret = math.clamp(p17 / 10, 0, 1);
    local math_pow_ret = math.pow(math_clamp_ret, 1.5);
    u6 = {
        Flame = {
            Rate = math.floor(0.5 + (u15.Flame.Rate + (u7.Flame.Rate - u15.Flame.Rate) * math_pow_ret)),
            Speed = math.floor(0.5 + (u15.Flame.Speed + (u7.Flame.Speed - u15.Flame.Speed) * math_pow_ret)),
            Size = u15.Flame.Size + (u7.Flame.Size - u15.Flame.Size) * math_pow_ret
        }
    };
    u5 = {
        Flame = {
            Rate = math.floor(0.5 + (u12.Flame.Rate + (u8.Flame.Rate - u12.Flame.Rate) * math_pow_ret)),
            Speed = math.floor(0.5 + (u12.Flame.Speed + (u8.Flame.Speed - u12.Flame.Speed) * math_pow_ret)),
            Size = u12.Flame.Size + (u8.Flame.Size - u12.Flame.Size) * math_pow_ret
        }
    };
    u13 = {
        Flame = {
            Rate = u5.Flame.Rate - u6.Flame.Rate,
            Speed = u5.Flame.Speed - u6.Flame.Speed,
            Size = u5.Flame.Size - u6.Flame.Size
        }
    };

    for i = 1, 6 do
        local v18 = (i - 1) / 5;
        local math_floor_ret = math.floor(u6.Flame.Speed + u13.Flame.Speed * v18 + 0.5);
        local math_min_ret = math.min(10, math_floor_ret);
        u14[i] = {
            Flame = {
                Rate = u6.Flame.Rate + u13.Flame.Rate * v18,
                Speed = u9[math_min_ret],
                Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, u6.Flame.Size + u13.Flame.Size * v18), NumberSequenceKeypoint.new(1, 0) })
            }
        };
        local _ = i;
    end;
end;

local u19 = -1;

local function resolveQLNext() -- Line: 196
    -- upvalues: u19 (ref)
    for i = 0, 21 do
        local SavedQualityLevel = UserSettings().GameSettings.SavedQualityLevel;
        local v20;

        if tostring(SavedQualityLevel) == "Enum.SavedQualitySetting.QualityLevel" .. tostring(i) then
            u19 = i;
            v20 = i;
        else
            v20 = i;
        end;
    end;
end;

UserSettings().GameSettings.Changed:connect(function() -- Line: 207
    -- upvalues: resolveQLNext (copy)
    resolveQLNext();
end);
local u21 = {};

function u1.IncrementTicks() -- Line: 216
    -- upvalues: u1 (copy), u3 (copy), u21 (ref), u4 (copy), u10 (ref), u16 (ref), resolveQLNext (copy), u19 (ref), u14 (copy)
    local ActiveFlames = u1.ActiveFlames;
    local v22 = {};
    local v23 = false;

    for i = 1, 11 do
        v22[i] = ActiveFlames[i + 1];
        local v24;

        if #v22[i] > 0 then
            v24 = i;
            v23 = true;
        else
            u3[i] = -1;
            v24 = i;
        end;
    end;

    v22[12] = {};
    u3[12] = -1;
    local v25 = ActiveFlames[1];

    for _, v in ipairs(v25) do
        if v.A then
            local F = v.F;

            if F:FindFirstChild("PF") then
                F.PF.Enabled = false;
            end;

            if F:FindFirstChild("PS") then
                F.PS.Enabled = false;
            end;
        end;
    end;

    for _, v in ipairs(u21) do
        v.F:Destroy();
        u4[v.ID] = nil;
    end;

    u21 = v25;
    u1.ActiveFlames = v22;

    if u10 then
        u10 = false;
        u16 = -1;
        resolveQLNext();
        u1.UpdateQualityLevel(u19);
    end;

    for i, v in ipairs(v22) do
        local Size = u14[math.min(i, 6)].Flame.Size;

        for _, v3 in ipairs(v) do
            if v3.A and v3.F:FindFirstChild("PF") then
                v3.F.PF.Size = Size;
            end;
        end;
    end;

    return v23;
end;

local u26 = false;

function u1.RunUpdateLoop() -- Line: 288
    -- upvalues: u26 (ref), resolveQLNext (copy), u19 (ref), u16 (ref), u1 (copy), u3 (copy), u14 (copy), u10 (ref)
    u26 = true;
    resolveQLNext();
    local u27 = 0;
    local u28 = true;
    task.spawn(function() -- Line: 298
        -- upvalues: u19 (ref), u16 (ref), u1 (ref), u27 (ref), u26 (ref), u28 (ref), u3 (ref), u14 (ref), u10 (ref)
        while true do
            task.wait(0.125);
            local v29 = u19;

            if v29 ~= u16 then
                u16 = v29;
                u1.UpdateQualityLevel(u19);
            end;

            u27 = u27 + 1;

            if u27 >= 8 then
                u27 = 0;

                if not u1.IncrementTicks() then
                    u26 = false;

                    return;
                end;
            end;

            u28 = not u28;

            for i, v in ipairs(u1.ActiveFlames) do
                local v30 = tick();

                if #v <= 0 then
                    u3[i] = v30;
                else
                    local v31 = u3[i];

                    if v31 < 0 then
                        v31 = tick() - 1;
                    end;

                    local v32 = v30 - v31;
                    local v33 = u14[math.min(i, 6)];

                    if v33 then
                        local math_floor_ret = math.floor(v32 * v33.Flame.Rate);

                        if math_floor_ret > 0 then
                            local v34;

                            if u28 then
                                local math_floor_ret2 = math.floor(math_floor_ret * 0.5 + 0.5);
                                v34 = math.max(1, math_floor_ret2);
                            else
                                v34 = 0;
                            end;

                            u3[i] = v30;
                            local Speed = v33.Flame.Speed;

                            for _, v3 in ipairs(v) do
                                local F = v3.F;

                                if F:FindFirstChild("PF") then
                                    F.PF.Speed = Speed;
                                    F.PF:Emit(math_floor_ret);

                                    if v3.M then
                                        F.PS:Emit(v34);
                                    end;
                                end;
                            end;
                        end;
                    else
                        u10 = true;
                    end;
                end;
            end;
        end;
    end);
end;

function u1.AddFlame(p35, p36, p37, p38, p39) -- Line: 417
    -- upvalues: u11 (ref), PlayerFlames (copy), u1 (copy), u4 (copy), u10 (ref), u16 (ref), resolveQLNext (copy), u19 (ref), u14 (copy), u26 (ref)
    if u11 < 0 then
        local LocalPlayer = game:GetService("Players").LocalPlayer;

        if not LocalPlayer then
            return;
        end;

        u11 = LocalPlayer.UserId;
    end;

    local v40 = script.FlamesTest:Clone();
    v40.Name = "Flm" .. p37;
    v40.Position = p35;
    v40.Parent = PlayerFlames;
    v40.Sound:Play();

    if p39 then
        v40.PF.Color = script.DarkFlame.PF.Color;
    end;

    game:GetService("Debris"):AddItem(v40, 14);
    local v41 = u11 == p38;

    if not v41 then
        if p39 then
            v40.PF.Color = script.OtherPFDark.Color;
        else
            v40.PF.Color = script.OtherPF.Color;
        end;
    end;

    local math_min_ret = math.min(p36, 12);
    local v42 = {
        A = true,
        F = v40,
        M = v41,
        ID = p37,
        D = p39
    };
    table.insert(u1.ActiveFlames[math_min_ret], v42);
    u4[p37] = v42;

    if u10 then
        u10 = false;
        u16 = -1;
        resolveQLNext();
        u1.UpdateQualityLevel(u19);
    end;

    v40.PF.Size = u14[math.min(math_min_ret, 6)].Flame.Size;

    if not u26 then
        u1.RunUpdateLoop();
    end;
end;

function u1.MakeFlameDark(p43) -- Line: 499
    -- upvalues: u4 (copy)
    local v44 = u4[p43];

    if not v44 then
        return;
    end;

    if v44.D then
        return;
    end;

    if v44.M then
        v44.F.PF.Color = script.DarkFlame.PF.Color;

        return;
    end;

    v44.F.PF.Color = script.OtherPFDark.Color;
end;

function u1.DestroyFlame(p45) -- Line: 525
    -- upvalues: u4 (copy)
    local v46 = u4[p45];

    if not v46 then
        return;
    end;

    if not (v46.A and v46.F) then
        return;
    end;

    v46.A = false;
    local F = v46.F;

    if F:FindFirstChild("PF") then
        F.PF.Enabled = false;
    end;

    if F:FindFirstChild("PS") then
        F.PS.Enabled = false;
    end;

    F:Destroy();
end;

function u1.Run(p47) -- Line: 562
    -- upvalues: u1 (copy)
    local A = p47.A;

    if A == "N" then
        u1.AddFlame(p47.P, p47.T, p47.FID, p47.PID, p47.D);

        return;
    end;

    if A == "D" then
        u1.DestroyFlame(p47.FID);
    end;
end;

return u1;