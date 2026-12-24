-- Decompiled with Potassium's decompiler.

local u1 = {
    Enabled = true,
    ItemName = "Slot-Swapper",
    EventName = "SwapHiveSlots",
    AnimationEnabled = true,
    AnimationTime = 0.4,
    AnimationName = "SlotSwap"
};

local function isSlot(p2, p3) -- Line: 65
    if type(p2) ~= "number" or type(p3) ~= "number" then
        return false;
    end;

    if p2 ~= p2 or p3 ~= p3 then
        return false;
    end;

    if p2 ~= math.floor(p2) or p3 ~= math.floor(p3) then
        return false;
    end;

    local v4;

    if p2 >= 1 and (p2 <= 5 and p3 >= 1) then
        v4 = p3 <= 10;
    else
        v4 = false;
    end;

    return v4;
end;

local function isUnlocked(p5, p6, p7) -- Line: 73
    return (type(p7) ~= "number" and 25 or p7) >= (p6 - 1) * 5 + (p5 - 1) + 1;
end;

local function getBee(p8, p9, p10) -- Line: 80
    if type(p8) ~= "table" then
        return nil;
    end;

    local v11 = p8["x" .. p9];

    if type(v11) ~= "table" then
        return nil;
    end;

    local v12 = v11["y" .. p10];

    if type(v12) == "table" and v12.Type ~= "Empty" then
        return v12;
    end;

    return nil;
end;

function u1.GetBee(p13, p14, p15) -- Line: 93
    if type(p13) ~= "table" then
        return nil;
    end;

    local v16 = p13["x" .. p14];

    if type(v16) ~= "table" then
        return nil;
    end;

    local v17 = v16["y" .. p15];

    if type(v17) == "table" and v17.Type ~= "Empty" then
        return v17;
    end;

    return nil;
end;

function u1.GetNeighbors(p18, p19) -- Line: 97
    local v20 = (p18 - 1) % 2 == 1 and 1 or -1;
    local v21 = {};

    for _, v in ipairs({
        { 0, 1 },
        { 0, -1 },
        { -1, 0 },
        { 1, 0 },
        { -1, v20 },
        { 1, v20 }
    }) do
        local v22 = p18 + v[1];
        local v23 = p19 + v[2];
        local v24;

        if type(v22) == "number" and type(v23) == "number" and (v22 == v22 and v23 == v23 and (v22 == math.floor(v22) and v23 == math.floor(v23) and (v22 >= 1 and (v22 <= 5 and v23 >= 1)))) then
            v24 = v23 <= 10;
        else
            v24 = false;
        end;

        if v24 then
            table.insert(v21, { v22, v23 });
        end;
    end;

    return v21;
end;

local function touchesBee(p25, p26, p27, p28, p29) -- Line: 127
    -- upvalues: u1 (copy)
    for _, v in ipairs(u1.GetNeighbors(p26, p27)) do
        if v[1] ~= p28 or v[2] ~= p29 then
            local v30 = v[1];
            local v31 = v[2];
            local v32;

            if type(p25) == "table" then
                local v33 = p25["x" .. v30];

                if type(v33) == "table" then
                    v32 = v33["y" .. v31];

                    if type(v32) ~= "table" or v32.Type == "Empty" then
                        v32 = nil;
                    end;
                else
                    v32 = nil;
                end;
            else
                v32 = nil;
            end;

            if v32 then
                return true;
            end;
        end;
    end;

    return false;
end;

function u1.CanChoose(p34, p35, p36, p37) -- Line: 142
    -- upvalues: touchesBee (copy)
    local v38;

    if type(p36) == "number" and type(p37) == "number" and (p36 == p36 and p37 == p37 and (p36 == math.floor(p36) and p37 == math.floor(p37) and (p36 >= 1 and (p36 <= 5 and p37 >= 1)))) then
        v38 = p37 <= 10;
    else
        v38 = false;
    end;

    if not v38 then
        return false;
    end;

    if (type(p35) ~= "number" and 25 or p35) < (p37 - 1) * 5 + (p36 - 1) + 1 then
        return false;
    end;

    local v39;

    if type(p34) == "table" then
        local v40 = p34["x" .. p36];

        if type(v40) == "table" then
            v39 = v40["y" .. p37];

            if type(v39) ~= "table" or v39.Type == "Empty" then
                v39 = nil;
            end;
        else
            v39 = nil;
        end;
    else
        v39 = nil;
    end;

    return v39 and true or (p37 == 1 and true or touchesBee(p34, p36, p37));
end;

function u1.Check(p41, p42, p43, p44, p45, p46) -- Line: 159
    -- upvalues: touchesBee (copy)
    local v47;

    if type(p43) == "number" and type(p44) == "number" and (p43 == p43 and p44 == p44 and (p43 == math.floor(p43) and p44 == math.floor(p44) and (p43 >= 1 and (p43 <= 5 and p44 >= 1)))) then
        v47 = p44 <= 10;
    else
        v47 = false;
    end;

    if v47 then
        local v48;

        if type(p45) == "number" and type(p46) == "number" and (p45 == p45 and p46 == p46 and (p45 == math.floor(p45) and p46 == math.floor(p46) and (p45 >= 1 and (p45 <= 5 and p46 >= 1)))) then
            v48 = p46 <= 10;
        else
            v48 = false;
        end;

        if v48 then
            if p43 == p45 and p44 == p46 then
                return false, "Same";
            end;

            if (type(p42) ~= "number" and 25 or p42) < (p44 - 1) * 5 + (p43 - 1) + 1 or (type(p42) ~= "number" and 25 or p42) < (p46 - 1) * 5 + (p45 - 1) + 1 then
                return false, "Locked";
            end;

            local v49;

            if type(p41) == "table" then
                local v50 = p41["x" .. p43];

                if type(v50) == "table" then
                    v49 = v50["y" .. p44];

                    if type(v49) ~= "table" or v49.Type == "Empty" then
                        v49 = nil;
                    end;
                else
                    v49 = nil;
                end;
            else
                v49 = nil;
            end;

            local v51;

            if type(p41) == "table" then
                local v52 = p41["x" .. p45];

                if type(v52) == "table" then
                    v51 = v52["y" .. p46];

                    if type(v51) ~= "table" or v51.Type == "Empty" then
                        v51 = nil;
                    end;
                else
                    v51 = nil;
                end;
            else
                v51 = nil;
            end;

            if not (v49 or v51) then
                return false, "Empty";
            end;

            if v49 and v51 then
                return true;
            end;

            if not v49 then
                local v53 = p44;
                p44 = p46;
                p46 = v53;
                v53 = p43;
                p43 = p45;
                p45 = v53;
            end;

            if p46 == 1 then
                return true;
            end;

            if touchesBee(p41, p45, p46, p43, p44) then
                return true;
            end;

            return false, "Apart";
        end;
    end;

    return false, "Slot";
end;

return u1;