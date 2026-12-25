-- Decompiled with Potassium's decompiler.

local u1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(27, 42, 53);
local Font_new_ret = Font.new("rbxasset://fonts/families/HighwayGothic.json", Enum.FontWeight.Bold);
local u2 = false;
local u3 = false;

local function u4() -- Line: 90
end;

local function start() -- Line: 92
    -- upvalues: u2 (ref), u3 (ref), Font_new_ret (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u4 (ref), u1 (copy)
    if u2 then
        return;
    end;

    local Players = game:GetService("Players");
    local TweenService = game:GetService("TweenService");
    local TradeLists = require(game.ReplicatedStorage.TradeLists);

    if not TradeLists.TRADE_LISTS_ENABLED then
        return;
    end;

    if not (TradeLists.OVER_HEAD_ENABLED or TradeLists.AT_HIVE_ENABLED) then
        return;
    end;

    u2 = true;
    local u5 = TradeLists.ShowsOverHeadInThisPlace();

    local function signsStayHere() -- Line: 108
        -- upvalues: u5 (copy), u3 (ref)
        return u5 or u3;
    end;

    local function tr(u6) -- Line: 114
        local success, result = pcall(function() -- Line: 115
            -- upvalues: u6 (copy)
            return require(game.ReplicatedStorage.Translate)(u6);
        end);

        if success and type(result) == "string" then
            return result;
        end;

        return u6;
    end;

    local u7 = {};

    local function makeSign(u8, p9, p10, p11, p12, p13) -- Line: 128
        -- upvalues: Font_new_ret (ref), TradeLists (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), Players (copy), TweenService (copy)
        local v14 = #p9 * 2.3 + (#p9 - 1) * 0.2;
        local v15 = 6;

        for _, v in ipairs(p9) do
            v15 = math.max(v15, #v.Keys * 1.5 + (#v.Keys - 1) * 0.1);
        end;

        local v16 = v15 * p12;
        local v17 = v14 * p12;
        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Name = "TradeListsSign";
        BillboardGui.Adornee = p10;
        BillboardGui.Size = UDim2.new(v16, 0, v17, 0);
        BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, p11 + v17 / 2, 0);
        BillboardGui.MaxDistance = p13;
        BillboardGui.LightInfluence = 0;
        BillboardGui.AlwaysOnTop = false;
        BillboardGui.Active = false;
        BillboardGui.ResetOnSpawn = false;
        local v18 = false;

        for i, v in ipairs(p9) do
            local v19 = (i - 1) * 2.5;
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Title" .. v.Name;
            TextLabel.AutoLocalize = false;
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = Font_new_ret;
            local u20 = TradeLists.TITLES[v.Name];
            local success, result = pcall(function() -- Line: 115
                -- upvalues: u20 (copy)
                return require(game.ReplicatedStorage.Translate)(u20);
            end);

            if success then
                if type(result) ~= "string" then
                    result = u20;
                end;
            else
                result = u20;
            end;

            TextLabel.Text = result;
            TextLabel.TextScaled = true;
            TextLabel.TextColor3 = Color3_fromRGB_ret;
            TextLabel.TextStrokeColor3 = Color3_fromRGB_ret2;
            TextLabel.TextStrokeTransparency = 0;
            TextLabel.Position = UDim2.new(0, 0, v19 / v14, 0);
            TextLabel.Size = UDim2.new(1, 0, 0.8 / v14, 0);
            TextLabel.Parent = BillboardGui;
            local v21 = #v.Keys;
            local v22 = (v15 - (v21 * 1.5 + (v21 - 1) * 0.1)) / 2;

            for _, v2 in ipairs(v.Keys) do
                local Info = TradeLists.GetInfo(v2);

                if Info then
                    local v23 = Info.BeequipID ~= nil;
                    local Instance_new_ret = Instance.new(v23 and "ImageButton" or "ImageLabel");
                    Instance_new_ret.Name = "Icon";
                    Instance_new_ret.BackgroundTransparency = 1;
                    Instance_new_ret.Image = Info.Image;
                    Instance_new_ret.ScaleType = Enum.ScaleType.Fit;
                    Instance_new_ret.Position = UDim2.new(v22 / v15, 0, (v19 + 0.8) / v14, 0);
                    Instance_new_ret.Size = UDim2.new(1.5 / v15, 0, 1.5 / v14, 0);
                    Instance_new_ret.Parent = BillboardGui;

                    if v23 then
                        Instance_new_ret.AutoButtonColor = false;
                        v18 = pcall(function() -- Line: 194
                            -- upvalues: Instance_new_ret (copy), TradeLists (ref), u8 (copy), v2 (copy)
                            require(game.ReplicatedStorage.Gui.TradeListsGui).AttachBeequipStats(Instance_new_ret, function() -- Line: 196
                                -- upvalues: TradeLists (ref), u8 (ref), v2 (ref)
                                return TradeLists.GetBeequipFile(u8, v2);
                            end);
                        end) and true or v18;
                    end;
                end;

                v22 = v22 + 1.6;
            end;
        end;

        if v18 then
            BillboardGui.Active = true;
            BillboardGui.Parent = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui") or p10;
        else
            BillboardGui.Parent = p10;
        end;

        local Size = BillboardGui.Size;
        BillboardGui.Size = UDim2.new(v16 * 0.8, 0, v17 * 0.8, 0);
        TweenService:Create(BillboardGui, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = Size
        }):Play();

        return BillboardGui;
    end;

    local function hivePlace(p24) -- Line: 225
        local SpawnPos = p24:FindFirstChild("SpawnPos");

        if not (SpawnPos and SpawnPos:IsA("CFrameValue")) then
            return nil;
        end;

        local Position = SpawnPos.Value.Position;

        if Position.Y < -1000 then
            return nil;
        end;

        return Position + Vector3.new(0, 0, -15);
    end;

    local function draw(p25) -- Line: 234
        -- upvalues: u7 (copy), TradeLists (copy), u5 (copy), u3 (ref), makeSign (copy)
        local v26 = u7[p25];

        if not v26 then
            return;
        end;

        local v27 = {};
        local v28 = "";

        if not TradeLists.IsHidden(p25) then
            for _, v in ipairs(TradeLists.LIST_NAMES) do
                local v29 = TradeLists.Get(p25, v);

                if #v29 > 0 then
                    table.insert(v27, {
                        Name = v,
                        Keys = v29
                    });
                    v28 = v28 .. v .. "=" .. table.concat(v29, "|") .. ";";
                end;
            end;
        end;

        local Head = v26.Head;
        local v30 = v26.Character or p25.Character;

        if v30 then
            v30 = v30:FindFirstChild("Head");
        end;

        local OVER_HEAD_ENABLED = TradeLists.OVER_HEAD_ENABLED;

        if OVER_HEAD_ENABLED then
            if v30 == nil or #v27 <= 0 then
                OVER_HEAD_ENABLED = false;
            else
                OVER_HEAD_ENABLED = u5 or u3 or os.clock() < (v26.ShowUntil or 0);
            end;
        end;

        local v31 = OVER_HEAD_ENABLED and v28 and v28 or "";

        if not (Head.Gui and (Head.Gui.Parent and (Head.Gui.Adornee == v30 and Head.Shown == v31))) then
            if Head.Gui then
                Head.Gui:Destroy();
                Head.Gui = nil;
            end;

            Head.Shown = v31;

            if OVER_HEAD_ENABLED then
                Head.Gui = makeSign(p25, v27, v30, 3.3, 1, 80);
            end;
        end;

        local Hive = v26.Hive;
        local v32;

        if TradeLists.AT_HIVE_ENABLED and ((u5 or u3) and #v27 > 0) then
            local SpawnPos = p25:FindFirstChild("SpawnPos");
            local v33;

            if SpawnPos and SpawnPos:IsA("CFrameValue") then
                local Position = SpawnPos.Value.Position;

                if Position.Y < -1000 then
                    v33 = nil;
                else
                    v33 = Position + Vector3.new(0, 0, -15);
                end;
            else
                v33 = nil;
            end;

            v32 = v33 or nil;
        else
            v32 = nil;
        end;

        local v34 = v32 and (v28 .. string.format("@%.1f,%.1f,%.1f", v32.X, v32.Y, v32.Z) or "") or "";

        if Hive.Shown ~= v34 or v32 and not (Hive.Gui and Hive.Gui.Parent) then
            if Hive.Gui then
                Hive.Gui:Destroy();
                Hive.Gui = nil;
            end;

            Hive.Shown = v34;

            if v32 then
                if not (Hive.Point and Hive.Point.Parent) then
                    local Attachment = Instance.new("Attachment");
                    Attachment.Name = "TradeListsHiveSign";
                    Attachment.Parent = workspace.Terrain;
                    Hive.Point = Attachment;
                end;

                Hive.Point.WorldPosition = v32;
                Hive.Gui = makeSign(p25, v27, Hive.Point, -1, 2, 150);

                return;
            end;

            if Hive.Point then
                Hive.Point:Destroy();
                Hive.Point = nil;
            end;
        end;
    end;

    local function safeDraw(p35) -- Line: 306
        -- upvalues: draw (copy)
        local success, result = pcall(draw, p35);

        if not success then
            warn("[Trade lists] A player\'s sign could not be drawn: " .. tostring(result));
        end;
    end;

    local function addPlayer(u36, p37) -- Line: 313
        -- upvalues: u7 (copy), TradeLists (copy), draw (copy)
        if u7[u36] then
            return;
        end;

        local u38 = {
            Conns = {},
            Character = p37,
            Head = {},
            Hive = {}
        };
        u7[u36] = u38;
        u38.Stop = TradeLists.Watch(u36, function() -- Line: 323
            -- upvalues: u36 (copy), draw (ref)
            local success, result = pcall(draw, u36);

            if not success then
                warn("[Trade lists] A player\'s sign could not be drawn: " .. tostring(result));
            end;
        end);

        if not p37 then
            table.insert(u38.Conns, u36.CharacterAdded:Connect(function(p39) -- Line: 328
                -- upvalues: u36 (copy), draw (ref)
                p39:WaitForChild("Head", 15);
                local success, result = pcall(draw, u36);

                if not success then
                    warn("[Trade lists] A player\'s sign could not be drawn: " .. tostring(result));
                end;
            end));
        end;

        local function watchSpawnPos(p40) -- Line: 335
            -- upvalues: u38 (copy), u36 (copy), draw (ref)
            if p40.Name ~= "SpawnPos" or not p40:IsA("CFrameValue") then
                return;
            end;

            table.insert(u38.Conns, p40.Changed:Connect(function() -- Line: 337
                -- upvalues: u36 (ref), draw (ref)
                local success, result = pcall(draw, u36);

                if not success then
                    warn("[Trade lists] A player\'s sign could not be drawn: " .. tostring(result));
                end;
            end));
            local success, result = pcall(draw, u36);

            if not success then
                warn("[Trade lists] A player\'s sign could not be drawn: " .. tostring(result));
            end;
        end;

        table.insert(u38.Conns, u36.ChildAdded:Connect(watchSpawnPos));
        local SpawnPos = u36:FindFirstChild("SpawnPos");

        if SpawnPos then
            watchSpawnPos(SpawnPos);
        end;

        local success, result = pcall(draw, u36);

        if not success then
            warn("[Trade lists] A player\'s sign could not be drawn: " .. tostring(result));
        end;
    end;

    local function removePlayer(p41) -- Line: 349
        -- upvalues: u7 (copy)
        local v42 = u7[p41];

        if not v42 then
            return;
        end;

        u7[p41] = nil;

        if v42.Stop then
            pcall(v42.Stop);
        end;

        for _, v in ipairs(v42.Conns) do
            v:Disconnect();
        end;

        if v42.Head.Gui then
            v42.Head.Gui:Destroy();
        end;

        if v42.Hive.Gui then
            v42.Hive.Gui:Destroy();
        end;

        if v42.Hive.Point then
            v42.Hive.Point:Destroy();
        end;
    end;

    Players.PlayerAdded:Connect(function(p43) -- Line: 360
        -- upvalues: addPlayer (copy)
        addPlayer(p43);
    end);
    Players.PlayerRemoving:Connect(removePlayer);

    for _, v in ipairs(Players:GetPlayers()) do
        addPlayer(v);
    end;

    u4 = function() -- Line: 368
        -- upvalues: u7 (copy), draw (copy)
        for i, _ in pairs(u7) do
            local success, result = pcall(draw, i);

            if not success then
                warn("[Trade lists] A player\'s sign could not be drawn: " .. tostring(result));
            end;
        end;
    end;

    function u1.ShowOverHeadFor(u44, p45) -- Line: 376
        -- upvalues: u7 (copy), draw (copy)
        local v46 = u7[u44];

        if not v46 then
            return;
        end;

        v46.ShowUntil = os.clock() + p45;
        local success, result = pcall(draw, u44);

        if not success then
            warn("[Trade lists] A player\'s sign could not be drawn: " .. tostring(result));
        end;

        task.delay(p45 + 0.05, function() -- Line: 381
            -- upvalues: u44 (copy), draw (ref)
            local success2, result2 = pcall(draw, u44);

            if not success2 then
                warn("[Trade lists] A player\'s sign could not be drawn: " .. tostring(result2));
            end;
        end);
    end;

    function u1.AddStandIn(p47, p48) -- Line: 391
        -- upvalues: addPlayer (copy)
        addPlayer(p47, p48);
    end;

    function u1.RemoveStandIn(p49) -- Line: 394
        -- upvalues: removePlayer (copy)
        removePlayer(p49);
    end;
end;

function u1.SetDemoShows(p50) -- Line: 403
    -- upvalues: u3 (ref), u4 (ref)
    if not game:GetService("RunService"):IsStudio() then
        return;
    end;

    u3 = p50 == true;
    u4();
end;

function u1.StartForDemo() -- Line: 410
    -- upvalues: start (copy), u1 (copy), u2 (ref)
    if not game:GetService("RunService"):IsStudio() then
        return false;
    end;

    local success, result = pcall(start);

    if not success then
        warn("[Trade lists] The lists over players\' heads did not start for the demo: " .. tostring(result));
    end;

    u1.SetDemoShows(true);

    return u2;
end;

function u1.StopForDemo() -- Line: 422
    -- upvalues: u1 (copy)
    u1.SetDemoShows(false);
end;

task.delay(3, function() -- Line: 427
    -- upvalues: start (copy)
    local success, result = pcall(start);

    if not success then
        warn("[Trade lists] The lists over players\' heads did not start: " .. tostring(result));
    end;
end);

local function showChatLines(p51) -- Line: 438
    if type(p51) ~= "table" then
        return;
    end;

    local TextChannels = game:GetService("TextChatService"):FindFirstChild("TextChannels");

    if TextChannels then
        TextChannels = TextChannels:FindFirstChild("RBXSystem");
    end;

    if not TextChannels then
        return;
    end;

    local Translate = require(game.ReplicatedStorage.Translate);

    for i, v in ipairs(p51) do
        if i > 2 then
            break;
        end;

        if type(v) == "string" then
            TextChannels:DisplaySystemMessage("<i>[" .. Translate(v) .. "]</i>");
        end;
    end;
end;

local success, result = pcall(function() -- Line: 461
    -- upvalues: showChatLines (copy), u1 (copy)
    local TradeLists = require(game.ReplicatedStorage.TradeLists);

    if not (TradeLists.TRADE_LISTS_ENABLED and TradeLists.CHAT_POST_ENABLED) then
        return;
    end;

    require(game.ReplicatedStorage.Events).ClientListen(TradeLists.EVENT_NAME, function(p52, p53, p54) -- Line: 465
        -- upvalues: showChatLines (ref), u1 (ref), TradeLists (copy)
        if p52 ~= "Chat" then
            return;
        end;

        local success, result = pcall(showChatLines, p53);

        if not success then
            warn("[Trade lists] The chat line was not written: " .. tostring(result));
        end;

        if typeof(p54) == "Instance" and (p54:IsA("Player") and u1.ShowOverHeadFor) then
            local CHAT_POST_SHOW_SECONDS = TradeLists.CHAT_POST_SHOW_SECONDS;

            if type(CHAT_POST_SHOW_SECONDS) == "number" and CHAT_POST_SHOW_SECONDS > 0 then
                pcall(u1.ShowOverHeadFor, p54, CHAT_POST_SHOW_SECONDS);
            end;
        end;
    end);
end);

if not success then
    warn("[Trade lists] Not listening for chat lines: " .. tostring(result));
end;

return u1;