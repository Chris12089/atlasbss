-- Decompiled with Potassium's decompiler.

local u1 = {
    DRIVE_STAT_PATH = { "MiscInfo", "DBDrives" },
    MAX_DRIVES_PER_TYPE = 500
};
u1.MAX_DRIVE_ENHANCEMENTS = u1.MAX_DRIVES_PER_TYPE * 4;
u1.DRIVE_COUNT_INDICES = {
    RedDrive = 1,
    WhiteDrive = 2,
    BlueDrive = 3,
    GlitchedDrive = 4
};
u1.DRIVE_TO_BEE_STAT_NAME = {
    RedDrive = "Attack",
    WhiteDrive = "Gather Amount",
    BlueDrive = "Convert Amount",
    GlitchedDrive = "Ability Rate"
};
u1.MAX_DRIVE_ENHANCEMENTS = 500;
u1.STAT_BONUS_VALUE_PER_DRIVE = {
    RedDrive = 0.03,
    WhiteDrive = 0.25,
    BlueDrive = 2,
    GlitchedDrive = 0.0005
};

function u1.GetDriveEnhancementCount(p2, p3) -- Line: 31
    -- upvalues: u1 (copy)
    return not (p2 and p2.MiscInfo) and 0 or (not p2.MiscInfo.DBDrives and 0 or math.min(p2.MiscInfo.DBDrives.Counts[u1.DRIVE_COUNT_INDICES[p3]], u1.MAX_DRIVES_PER_TYPE));
end;

function u1.DigitalBeeIsMaxed(p4) -- Line: 44
    -- upvalues: u1 (copy)
    local GetDriveEnhancementCount = u1.GetDriveEnhancementCount;

    return GetDriveEnhancementCount(p4, "GlitchedDrive") + GetDriveEnhancementCount(p4, "RedDrive") + GetDriveEnhancementCount(p4, "BlueDrive") + GetDriveEnhancementCount(p4, "WhiteDrive") >= u1.MAX_DRIVE_ENHANCEMENTS;
end;

return u1;