-- Decompiled with Potassium's decompiler.

local u1 = {};

local function getSecondSundayOfMarch(p2) -- Line: 22
    local os_time_ret = os.time({
        month = 3,
        day = 1,
        year = p2
    });

    return 8 + (7 - os.date("*t", os_time_ret).wday + 1) % 7;
end;

local function getFirstSundayOfNovember(p3) -- Line: 28
    local os_time_ret = os.time({
        month = 11,
        day = 1,
        year = p3
    });

    return (7 - os.date("*t", os_time_ret).wday + 1) % 7 + 1;
end;

local function isDST() -- Line: 35
    -- upvalues: getSecondSundayOfMarch (copy), getFirstSundayOfNovember (copy)
    local os_time_ret = os.time();
    local os_date_ret = os.date("*t", os_time_ret);
    local os_time_ret2 = os.time({
        month = 3,
        hour = 2,
        year = os_date_ret.year,
        day = getSecondSundayOfMarch(os_date_ret.year)
    });
    local os_time_ret3 = os.time({
        month = 11,
        hour = 2,
        year = os_date_ret.year,
        day = getFirstSundayOfNovember(os_date_ret.year)
    });
    local v4;

    if os_time_ret2 <= os_time_ret then
        v4 = os_time_ret < os_time_ret3;
    else
        v4 = false;
    end;

    return v4;
end;

function u1.IsDST() -- Line: 46
    return false;
end;

function u1.GetTime() -- Line: 50
    -- upvalues: u1 (copy)
    return os.time() + (u1.IsDST() and -18000 or -21600);
end;

function u1.GetDayOfMonth() -- Line: 58
    -- upvalues: u1 (copy)
    local Time = u1.GetTime();

    return tonumber(os.date("%d", Time));
end;

function u1.GetMonthOfYear() -- Line: 64
    -- upvalues: u1 (copy)
    local Time = u1.GetTime();

    return tonumber(os.date("%m", Time));
end;

function u1.GetWeekOfYear() -- Line: 69
    -- upvalues: u1 (copy)
    local Time = u1.GetTime();

    return tonumber(os.date("%W", Time));
end;

function u1.GetYear() -- Line: 74
    -- upvalues: u1 (copy)
    local Time = u1.GetTime();

    return tonumber(os.date("%Y", Time));
end;

function u1.GetHourSinceEpoch() -- Line: 80
    -- upvalues: u1 (copy)
    local Time = u1.GetTime();
    local math_floor_ret = math.floor(Time * 0.0002777777777777778);

    return math_floor_ret, 3600 - (Time - math_floor_ret * 3600);
end;

function u1.GetDaySinceEpoch() -- Line: 88
    -- upvalues: u1 (copy)
    local Time = u1.GetTime();
    local math_floor_ret = math.floor(Time * 0.000011574074074074073);

    return math_floor_ret, 86400 - (Time - math_floor_ret * 86400);
end;

function u1.GetMonthSinceEpoch() -- Line: 96
    -- upvalues: u1 (copy)
    local MonthOfYear = u1.GetMonthOfYear();

    return (u1.GetYear() - 1) * 12 + MonthOfYear;
end;

function u1.GetWeekSinceEpoch() -- Line: 103
    -- upvalues: u1 (copy)
    local WeekOfYear = u1.GetWeekOfYear();
    local v5 = (u1.GetYear() - 1) * 52.1429;

    return math.floor(v5) + WeekOfYear;
end;

function u1.GetEpochID(p6) -- Line: 111
    -- upvalues: u1 (copy)
    return u1["Get" .. p6 .. "SinceEpoch"]();
end;

function u1.SecondsUntilNextDayOld() -- Line: 117
    -- upvalues: u1 (copy)
    local Time = u1.GetTime();

    return os.time(os.date("*t", Time)) + 86400 - os.date("%S", Time) - os.date("%M", Time) * 60 - os.date("%H", Time) * 3600 - Time;
end;

function u1.SecondsUntilNextHour() -- Line: 126
    -- upvalues: u1 (copy)
    return (u1.GetHourSinceEpoch() + 1) * 3600 - u1.GetTime();
end;

function u1.SecondsUntilNextDay() -- Line: 139
    -- upvalues: u1 (copy)
    return (u1.GetDaySinceEpoch() + 1) * 86400 - u1.GetTime();
end;

function u1.SecondsUntilNextWeek() -- Line: 155
    -- upvalues: u1 (copy)
    local Time = u1.GetTime();
    local os_date_ret = os.date("*t", Time);
    local v7 = os_date_ret.wday == 1 and 7 or 8 - os_date_ret.wday;

    return os.time({
        hour = 23,
        min = 59,
        sec = 59,
        year = os_date_ret.year,
        month = os_date_ret.month,
        day = os_date_ret.day
    }) + (v7 - 1) * 86400 - Time;
end;

function u1.SecondsUntilNextMonth() -- Line: 166
    -- upvalues: u1 (copy)
    local Time = u1.GetTime();
    local os_date_ret = os.date("*t", Time);
    local year = os_date_ret.year;
    local v8 = os_date_ret.month + 1;

    if v8 > 12 then
        year = year + 1;
        v8 = 1;
    end;

    return os.time({
        day = 1,
        hour = 0,
        min = 0,
        sec = 0,
        year = year,
        month = v8
    }) - 1 - Time;
end;

function u1.SecondsUntilNextYear() -- Line: 183
    -- upvalues: u1 (copy)
    local Time = u1.GetTime();
    local os_date_ret = os.date("*t", Time);

    return os.time({
        month = 1,
        day = 1,
        hour = 0,
        min = 0,
        sec = 0,
        year = os_date_ret.year + 1
    }) - 1 - Time;
end;

function u1.TestDate() -- Line: 199
    -- upvalues: u1 (copy)
    local Time = u1.GetTime();
    os.date("*t", Time);
    local MonthOfYear = u1.GetMonthOfYear();
    local DayOfMonth = u1.GetDayOfMonth();
    local os_date_ret = os.date("%W", Time);
    local Year = u1.GetYear();
    print("year", Year, "month", MonthOfYear, "day", DayOfMonth, "week", os_date_ret);
    print("since epoch: month", u1.GetMonthSinceEpoch(), "week", u1.GetWeekSinceEpoch(), "day", u1.GetDaySinceEpoch());
    print((type(MonthOfYear)));
end;

function u1.TestSecondsUntilInterval() -- Line: 217
    -- upvalues: u1 (copy)
    local TimeString = require(game.ReplicatedStorage.TimeString);
    local v9 = u1.SecondsUntilNextYear();
    print(v9);
    print(TimeString(v9));
end;

return u1;