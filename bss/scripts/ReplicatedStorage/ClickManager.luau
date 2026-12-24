-- Decompiled with Potassium's decompiler.

local u1 = {};
local UserInputService = game:GetService("UserInputService");
local v2 = 10 * require(game.ReplicatedStorage.ScreenInfo).GetTileScale();
local u3 = v2 * v2;
local u4 = 0;
local u5 = {};
local u6 = {};
local u7 = {};
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret.FilterDescendantsInstances = {};
RaycastParams_new_ret.IgnoreWater = true;
local RaycastParams_new_ret2 = RaycastParams.new();
RaycastParams_new_ret2.RespectCanCollide = true;
RaycastParams_new_ret2.CollisionGroup = "Players";

function u1._ClickUpdate(p8) -- Line: 46
end;

function u1._ClickEnd(p9) -- Line: 50
    -- upvalues: u3 (copy), u1 (copy)
    local Input = p9.Input;

    if p9.OnEnds then
        for _, v in ipairs(p9.OnEnds) do
            v(p9);
        end;
    end;

    if time() - p9.StartTime < 0.3 then
        local v10 = Input.Position - p9.StartPos;

        if v10:Dot(v10) < u3 then
            u1._DoOnPress();
        end;
    end;
end;

function u1._PressRaycast(p11) -- Line: 85
end;

function u1._DoOnPress(p12) -- Line: 95
    -- upvalues: u5 (copy)
    for _, v in ipairs(u5) do
        if not v.Parts and (v.Action and v.Action(p12)) then
            print("processed click action ", v);

            return;
        end;
    end;
end;

local u13 = {};
u13.__index = u13;

function u13.OnEnd(p14, p15) -- Line: 130
    if p14.OnEnds then
        table.insert(p14.OnEnds, p15);

        return;
    end;

    p14.OnEnds = { p15 };
end;

local function _isValidClickInputType(p16) -- Line: 146
    local UserInputType = p16.UserInputType;

    if UserInputType == Enum.UserInputType.MouseButton1 then
        return true;
    end;

    if UserInputType == Enum.UserInputType.Touch then
        return true;
    end;

    if UserInputType.Value < Enum.UserInputType.Gamepad1.Value or UserInputType.Value > Enum.UserInputType.Gamepad8.Value then
        return false;
    end;

    local _ = p16.KeyCode == Enum.KeyCode.ButtonR2;

    return true;
end;

function u1._ProcessInputBegan(u17, p18) -- Line: 171
    -- upvalues: _isValidClickInputType (copy), u13 (copy), u7 (copy), u1 (copy)
    if p18 then
        return;
    end;

    if not _isValidClickInputType(u17) then
        return;
    end;

    local u19 = {
        Input = u17,
        Type = u17.UserInputType,
        StartPos = u17.Position,
        StartTime = time()
    };
    setmetatable(u19, u13);
    u19[u17] = u19;

    for _, v in ipairs(u7) do
        v(u19);
    end;

    local u20 = nil;
    u20 = u17.Changed:Connect(function(p21) -- Line: 203
        -- upvalues: u17 (copy), u1 (ref), u19 (copy), u20 (ref)
        if u17.UserInputState == Enum.UserInputState.Change then
            u1._ClickUpdate(u19);

            return;
        end;

        if u17.UserInputState == Enum.UserInputState.End then
            u1._ClickEnd(u19);

            if u20 then
                u20:Disconnect();
                u20 = nil;
            end;

            u19[u17] = nil;
        end;
    end);
end;

local u22 = false;

function u1.Init() -- Line: 228
    -- upvalues: u22 (ref), UserInputService (copy), u1 (copy)
    if u22 then
        return;
    end;

    u22 = true;
    UserInputService.InputBegan:Connect(u1._ProcessInputBegan);
end;

u1.Init();

function u1.AddClickablePart(p23, p24, p25) -- Line: 245
end;

function u1.GetActionByTag(p26) -- Line: 252
    -- upvalues: u5 (copy)
    for i, v in ipairs(u5) do
        if v.Tag == p26 then
            return v, i;
        end;
    end;

    return nil;
end;

function u1.GetActionByID(p27) -- Line: 261
    -- upvalues: u5 (copy)
    for i, v in ipairs(u5) do
        if v.ID == p27 then
            return v, i;
        end;
    end;

    return nil;
end;

function u1.AddAction(p28) -- Line: 273
    -- upvalues: u4 (ref), u7 (copy), u1 (copy), u5 (copy)
    if type(p28) ~= "table" then
        error("invalid click action params");
    end;

    local v29 = p28.Priority or 1;
    local v30 = u4 + 1;
    u4 = v30;
    local v31 = {
        ID = v30,
        Action = p28.Action or p28.Func,
        Priority = v29,
        Tag = p28.Tag,
        OnStart = p28.OnStart
    };

    if v31.OnStart then
        table.insert(u7, v31.OnStart);
    end;

    if p28.Parts then
        u1.AddParts(v31, p28.Parts);
    end;

    local v32 = #u5 + 1;

    for i, v in ipairs(u5) do
        if v.Priority < v29 then
            v32 = i;
            break;
        end;
    end;

    table.insert(u5, v32, v31);

    return v31;
end;

function u1.RemoveAction(p33) -- Line: 325
    -- upvalues: u1 (copy), u5 (copy), u7 (copy)
    local v34 = type(p33);
    local v35 = nil;

    if v34 == "string" then
        local v36;
        v36, v35 = u1.GetActionByTag(p33);
    elseif v34 == "number" then
        local v37;
        v37, v35 = u1.GetActionByID(p33);
    else
        for i, v in ipairs(u5) do
            if v == v then
                v35 = i;
                break;
            end;
        end;
    end;

    if not v35 then
        return false;
    end;

    local v38 = u5[v35];

    if v38.Parts then
        u1.RemoveParts(v38.Parts);
    end;

    if v38.OnStart then
        for i, v in ipairs(u7) do
            if v == v38.OnStart then
                table.remove(u7, i);
                break;
            end;
        end;
    end;

    table.remove(u5, v35);

    return true, v35;
end;

function u1.AddParts(p39, p40) -- Line: 371
    -- upvalues: u6 (copy)
    if not p39.Parts then
        p39.Parts = {};
    end;

    for _, v in ipairs(p40) do
        u6[v] = p39;
    end;
end;

function u1.RemoveParts(p41) -- Line: 386
    -- upvalues: u6 (copy)
    for _, v in ipairs(p41) do
        u6[v] = nil;
    end;
end;

return u1;