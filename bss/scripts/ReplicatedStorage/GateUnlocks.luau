-- Decompiled with Potassium's decompiler.

local u1 = {
    ENABLED = true,
    FOLDER = "Gates",
    CAMERA_ATTACHMENT = "UnlockCameraPos",
    CAMERA_END_ATTACHMENT = "UnlockCameraEnd",
    ID_ATTRIBUTE = "UnlockID",
    OFF_ATTRIBUTE = "UnlockCutscene",
    EVENT = "GateUnlockEvent",
    FILE_KEY = "GatesUnlocked",
    DELAY = 1,
    START_HOLD = 0,
    ZOOM_TIME = 1.75,
    FLASH_AT = 1.9,
    AFTER = 1.8,
    END_MARGIN = 2,
    END_SHARE = 0.6,
    COLOR_TIME = 0.4,
    ORB_RADIUS_SHARE = 0.5,
    ORB_RADIUS_MIN = 8,
    ORB_RADIUS_MAX = 30,
    ORB_CAMERA_SHARE = 0.5,
    ORB_TIME = 0.9,
    ORB_COLOR = Color3.fromRGB(170, 255, 170),
    HIDES_UI = true,
    FREEZES_PLAYER = true,
    QUIET_MAX = 120,
    ASK_TIMEOUT = 5,
    ASK_AGAIN = 5,
    LIST_TRIES = 20,
    LIST_WAIT = 3,
    RED = Color3.fromRGB(255, 0, 0),
    RED_TRANSPARENCY = 0.1,
    GREEN = Color3.fromRGB(0, 255, 0),
    GREEN_TRANSPARENCY = 0.5
};
local u2 = nil;
local u3 = nil;
local u4 = nil;

function u1.IsSwitchedOff(p5) -- Line: 135
    -- upvalues: u1 (copy)
    return p5:GetAttribute(u1.OFF_ATTRIBUTE) == false;
end;

local function entryOf(p6) -- Line: 141
    -- upvalues: u1 (copy)
    if u1.IsSwitchedOff(p6) then
        return nil;
    end;

    local Door = p6:FindFirstChild("Door");
    local Requirements = p6:FindFirstChild("Requirements");
    local v7 = p6:FindFirstChild(u1.CAMERA_ATTACHMENT, true);

    if not (Door and Door:IsA("BasePart")) then
        return nil;
    end;

    if not (Requirements and Requirements:IsA("ModuleScript")) then
        return nil;
    end;

    if not (v7 and v7:IsA("Attachment")) then
        return nil;
    end;

    local v8 = p6:FindFirstChild(u1.CAMERA_END_ATTACHMENT, true);

    if not (v8 and v8:IsA("Attachment")) then
        v8 = nil;
    end;

    local Attribute = p6:GetAttribute(u1.ID_ATTRIBUTE);

    if type(Attribute) ~= "string" or Attribute == "" then
        Attribute = p6.Name;
    end;

    return {
        ID = Attribute,
        Model = p6,
        Door = Door,
        Requirements = Requirements,
        CameraPos = v7,
        CameraEnd = v8
    };
end;

local function look() -- Line: 171
    -- upvalues: u2 (ref), u3 (ref), u4 (ref), u1 (copy), entryOf (copy)
    u2 = {};
    u3 = {};
    u4 = {};
    local v9 = workspace:FindFirstChild(u1.FOLDER);

    if not v9 then
        return;
    end;

    local v10 = {};
    local v11 = {};

    for _, child in ipairs(v9:GetChildren()) do
        local v12 = entryOf(child);

        if v12 then
            table.insert(v10, v12);
            v11[v12.ID] = (v11[v12.ID] or 0) + 1;
        end;
    end;

    for _, v in ipairs(v10) do
        if v11[v.ID] == 1 then
            table.insert(u2, v);
            u3[v.Model] = v;
            u4[v.ID] = v;
        else
            warn("Gate unlocks: more than one gate has the ID \"" .. v.ID .. "\", so none of them plays its cutscene. Give one of them the attribute " .. u1.ID_ATTRIBUTE .. " with a name of its own.");
        end;
    end;
end;

function u1.GetGates() -- Line: 202
    -- upvalues: u2 (ref), look (copy)
    if not u2 then
        look();
    end;

    return u2;
end;

function u1.GetEntry(p13) -- Line: 208
    -- upvalues: u2 (ref), look (copy), u3 (ref)
    if not u2 then
        look();
    end;

    return u3[p13];
end;

function u1.FindGate(p14) -- Line: 214
    -- upvalues: u2 (ref), look (copy), u4 (ref)
    if not u2 then
        look();
    end;

    return u4[p14];
end;

function u1.LookAgain() -- Line: 220
    -- upvalues: u2 (ref)
    u2 = nil;
end;

return u1;